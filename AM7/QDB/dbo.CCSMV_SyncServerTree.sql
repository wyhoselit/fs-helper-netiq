IF OBJECT_ID ( 'dbo.CCSMV_SyncServerTree', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CCSMV_SyncServerTree]
GO


CREATE PROCEDURE [dbo].[CCSMV_SyncServerTree] @retrievalmode_p int = 1
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CCSMV_SyncServerTree: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @mt int, @stime int, @pidx int
EXEC master..nq_time @mt output
exec master..nqp_sp_try 'CCSMV_SyncServerTree', @pidx output, @stime output

DECLARE @rc int
DECLARE @cachemanagerid int
DECLARE @lastretrievaltime int
DECLARE @modificationtime int
DECLARE @objid int, @objname varchar(40), @typeid int
DECLARE @ASSERT int
SET @ASSERT = 1 

SET @modificationtime = 0
SET @rc = -1
SET @cachemanagerid = 0
SET @lastretrievaltime = -1

DECLARE @retrievalmode int
SET @retrievalmode = 0

EXEC @rc = dbo.CCSMV_SyncServerTreeMode @retrievalmode output
IF (@rc <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CCSMV_SyncServerTree: failed to call CCSMV_SyncServerTreeMode @retrievalmode',
		18,-1)
	RETURN -1
END
IF ((@retrievalmode = 0 OR @retrievalmode = 3) AND (@retrievalmode_p = 1 OR @retrievalmode_p = 2))
	
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CCSMV_SyncServerTree: Mode has changed to CompleteRetrieval since cache manager called CCSMV_SyncServerTreeMode',
		18,-1)
	RETURN -1
END

DECLARE @datasourcename VARCHAR(255)
SELECT @datasourcename = ValueStr FROM dbo.CC_Parameter WHERE ParamName = 'DataSourceName'
IF (@datasourcename IS NULL OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CCSMV_SyncServerTree: failed to find @datasourcename.',
		18,-1)
	RETURN -1
END

SELECT @lastretrievaltime = LastRetrievalTime 
	FROM dbo.CC_CMLastModFetchTime
	WHERE CacheManagerID = @cachemanagerid
	AND TableName = 'SMV Server Tree'
IF (@@ERROR <> 0 OR @lastretrievaltime < 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CCSMV_SyncServerTree: Failed to fetch last retrieval time for cache manager %d',
		18,-1, @cachemanagerid)
	RETURN -1
END

BEGIN TRANSACTION

UPDATE dbo.CC_CMLastModFetchTime
 	SET LastRetrievalTime = @mt-5 
	WHERE CacheManagerID = @cachemanagerid
	AND TableName = 'SMV Server Tree'
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CCSMV_SyncServerTree: Fail to UPDATE LastRetrievalTime for CMID %d.',
		18,-1, @cachemanagerid)
	SET @rc = -1
	GOTO ERROROUT
END
SET @rc = 0

IF (@retrievalmode_p = 0 OR @retrievalmode_p = 3)
BEGIN
	
	SELECT @datasourcename AS DataSourceName, o.RootMachineObjID, o.RootSrvObjID, o.ObjID, 
		o.JobCount, o.C1EventCount, o.C2EventCount, o.C3EventCount, o.C4EventCount,
		vh.ParentObjID, vh.Status, vh.ModificationTime, NULL, NULL, NULL 
		FROM dbo.CCSMV_ServerForTree sft, dbo.ViewHierarchy vh, dbo.Object o
		WHERE sft.SrvObjID = o.RootSrvObjID
		AND o.ObjID = vh.ObjID
		AND vh.ViewID = 0 
		AND vh.Status & 0x08000000 = 0
		AND  o.Status & 0x08000000 = 0
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CCSMV_SyncServerTree: Fail to full retrieve for cache manager %d',
			18,-1, @cachemanagerid)
		SET @rc = -1
		GOTO ERROROUT
	END
	UPDATE dbo.CC_CMLastModFetchTime
		SET	FullRetrievalRequired = 0 
	WHERE CacheManagerID = @cachemanagerid
	AND TableName='SMV Server Tree'
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CCSMV_SyncServerTree: Fail to UPDATE CC_CMLastModFetchTime for cache manager %d, TableName(''SMV Server Tree'')',
			18,-1, @cachemanagerid)
		SET @rc = -1
		GOTO ERROROUT
	END
	SET @rc = 0
	GOTO OKOUT
END

ELSE 
BEGIN
	
	
	SELECT @datasourcename AS DataSourceName, o.RootMachineObjID, o.RootSrvObjID, o.ObjID, 
		o.JobCount, o.C1EventCount, o.C2EventCount, o.C3EventCount, o.C4EventCount,
		vh.ParentObjID, vh.Status, vh.ModificationTime, NULL, NULL, NULL 
		FROM dbo.CCSMV_ServerForTree sft, dbo.ViewHierarchy vh, dbo.Object o
		WHERE sft.SrvObjID = o.RootSrvObjID
		AND o.ObjID = vh.ObjID
		AND vh.ViewID = 0 
		AND (vh.ModificationTime >= @lastretrievaltime
		    OR o.ModificationTime >= @lastretrievaltime 
		    OR sft.InsertionTime >= @lastretrievaltime)
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CCSMV_SyncServerTree: Fail to incrementally retrieve for cache manager %d, @lastretrievaltime(%d).',
			18,-1, @cachemanagerid, @lastretrievaltime)
		SET @rc = -1
		GOTO ERROROUT
	END
	SET @rc = 0
	GOTO OKOUT
END

GOTO OKOUT


ERROROUT:
ROLLBACK TRANSACTION
exec master..nqp_sp_error @pidx
RETURN @rc

OKOUT:
COMMIT TRANSACTION
exec master..nqp_sp_done @pidx, @stime
RETURN @rc 


GO


