IF OBJECT_ID ( 'dbo.CCSMV_SyncJobObject', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CCSMV_SyncJobObject]
GO




CREATE PROCEDURE [dbo].[CCSMV_SyncJobObject] @retrievalmode_p int = 1
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CCSMV_SyncJobObject: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @mt int, @stime int, @pidx int
EXEC master..nq_time @mt output
exec master..nqp_sp_try 'CCSMV_SyncJobObject', @pidx output, @stime output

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

EXEC @rc = dbo.CCSMV_SyncJobObjectMode @retrievalmode output
IF (@rc <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CCSMV_SyncJobObject: failed to call CCSMV_SyncJobObjectMode @retrievalmode output',
		18,-1)
	RETURN -1
END
IF ((@retrievalmode = 0 OR @retrievalmode = 3) AND (@retrievalmode_p = 1 OR @retrievalmode_p = 2))
	
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CCSMV_SyncJobObject: Mode has changed to CompleteRetrieval since cache manager called CCSMV_SyncJobObjectMode',
		18,-1)
	RETURN -1
END

DECLARE @datasourcename VARCHAR(255)
SELECT @datasourcename = ValueStr FROM dbo.CC_Parameter WHERE ParamName = 'DataSourceName'
IF (@datasourcename IS NULL OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CCSMV_SyncJobObject: failed to find @datasourcename.',
		18,-1)
	RETURN -1
END

SELECT @lastretrievaltime = LastRetrievalTime 
	FROM dbo.CC_CMLastModFetchTime
	WHERE CacheManagerID = @cachemanagerid
	AND TableName = 'JobObject'
IF (@@ERROR <> 0 OR @lastretrievaltime < 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CCSMV_SyncJobObject: Failed to fetch last retrieval time for cache manager %d',
		18,-1, @cachemanagerid)
	RETURN -1
END

SELECT @modificationtime = ModificationTime
	FROM dbo.CC_CMLastModFetchTime
	WHERE CacheManagerID = @cachemanagerid
	AND TableName = 'JobObject'
IF (@@ERROR <> 0 OR @modificationtime < 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CCSMV_SyncJobObject: Failed to fetch @modificationtime for cache manager %d',
		18,-1, @cachemanagerid)
	RETURN -1
END

BEGIN TRANSACTION

SET @rc = 0

IF (@retrievalmode_p = 0 OR @retrievalmode_p = 3)
BEGIN
	
	SELECT @datasourcename AS DataSourceName, JobID, TargetObjID, RootSrvObjID,
		ModificationTime, Status, NULL 
		FROM dbo.JobObject
		WHERE Status & 0x08000000 = 0
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CCSMV_SyncJobObject: Fail to SELECT from JobObject for cache manager %d',
			18,-1, @cachemanagerid)
		SET @rc = -1
		GOTO ERROROUT
	END
	UPDATE dbo.CC_CMLastModFetchTime
		SET	ModificationTime=CASE WHEN @mt>ModificationTime THEN @mt
						ELSE ModificationTime END,
	      		FullRetrievalRequired = 0 
	WHERE CacheManagerID = @cachemanagerid
	AND TableName='JobObject'
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CCSMV_SyncJobObject: Fail to UPDATE CC_CMLastModFetchTime for cache manager %d, TableName(''JobObject'')',
			18,-1, @cachemanagerid)
		SET @rc = -1
		GOTO ERROROUT
	END
	SET @rc = 0
	GOTO OKOUT
END

ELSE 
BEGIN
	
	
	SELECT @datasourcename AS DataSourceName, JobID, TargetObjID, RootSrvObjID,
		ModificationTime, Status, NULL 
		FROM dbo.JobObject
		WHERE Status & 0x08000000 = 0
		AND ModificationTime >= @lastretrievaltime
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CCSMV_SyncJobObject: Fail to SELECT incrementally from JobObject for cache manager %d',
			18,-1, @cachemanagerid)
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
UPDATE dbo.CC_CMLastModFetchTime
 	SET LastRetrievalTime = @mt-5 
	WHERE CacheManagerID = @cachemanagerid
	AND TableName = 'JobObject'
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CCSMV_SyncJobObject: Fail to UPDATE LastRetrievalTime for CMID %d.',
		18,-1, @cachemanagerid)
	SET @rc = -1
	GOTO ERROROUT
END

COMMIT TRANSACTION
exec master..nqp_sp_done @pidx, @stime
RETURN @rc 


GO


