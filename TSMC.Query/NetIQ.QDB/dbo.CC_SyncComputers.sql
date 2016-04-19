IF OBJECT_ID ( 'dbo.CC_SyncComputers', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_SyncComputers]
GO

CREATE PROCEDURE dbo.CC_SyncComputers @retrievalmode_p int = 1
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_SyncComputers: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @mt int, @stime int, @pidx int
EXEC master..nq_time @mt output
exec master..nqp_sp_try 'CC_SyncComputers', @pidx output, @stime output

DECLARE @rc int
DECLARE @cachemanagerid int
DECLARE @lastretrievaltime int
DECLARE @modificationtime int

DECLARE @objid int, @objname varchar(40), @typeid int

SET @modificationtime = 0
SET @rc = -1
SET @cachemanagerid = 0
SET @lastretrievaltime = -1

DECLARE @retrievalmode int
SET @retrievalmode = 0

Declare @MaxTypeID int

EXEC @rc = dbo.CC_SyncComputersMode @retrievalmode output
IF (@rc <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncComputers: failed to call CC_SyncComputersMode @retrievalmode',
		18,-1)
	RETURN -1
END

IF (@retrievalmode = 3 AND @retrievalmode_p = 1)
	
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncComputers: Mode has changed to CompleteRetrieval since cache manager called CC_SyncComputersMode',
		18,-1)
	RETURN -1
END

SELECT @lastretrievaltime = LastRetrievalTime,
	@modificationtime = ModificationTime
	FROM dbo.CC_CMLastModFetchTime
	WHERE CacheManagerID = @cachemanagerid
	AND TableName = 'Computer'
IF (@@ERROR <> 0 OR @lastretrievaltime < 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncComputers: Failed to fetch last retrieval time for cache manager %d',
		18,-1, @cachemanagerid)
	RETURN -1
END

BEGIN TRANSACTION

UPDATE dbo.CC_CMLastModFetchTime
 	SET LastRetrievalTime = @mt-5, 
 		ModificationTime = @mt
	WHERE CacheManagerID = @cachemanagerid
	AND TableName = 'Computer'
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_SyncComputers: Fail to UPDATE LastRetrievalTime for CMID %d.',
		18,-1, @cachemanagerid)
	SET @rc = -1
	GOTO ERROROUT
END
SET @rc = 0

IF (@retrievalmode_p = 0 OR @retrievalmode_p = 3)
BEGIN
	
	SELECT ObjID,Name,TypeID,Status
	FROM dbo.Object
	WHERE
	((Status & 0x08000000) = 0) AND
	ObjID = RootMachineObjID
	
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_SyncComputers: Fail to full retrieve for cache manager %d',
			18,-1, @cachemanagerid)
		SET @rc = -1
		GOTO ERROROUT
	END
	UPDATE dbo.CC_CMLastModFetchTime
		SET	FullRetrievalRequired = 0 
	WHERE CacheManagerID = @cachemanagerid
	AND TableName='Computer'
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_SyncComputers: Fail to UPDATE CC_CMLastModFetchTime for cache manager %d, TableName(''SMV Server Tree'')',
			18,-1, @cachemanagerid)
		SET @rc = -1
		GOTO ERROROUT
	END
	SET @rc = 0
END

ELSE 
BEGIN
	
	
	
	SELECT ObjID,Name,TypeID,Status
	FROM dbo.Object
	WHERE
		ModificationTime >= @lastretrievaltime
		AND ObjID = RootMachineObjID
	
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_SyncComputers: Fail to incrementally retrieve for cache manager %d, @lastretrievaltime(%d).',
			18,-1, @cachemanagerid, @lastretrievaltime)
		SET @rc = -1
		GOTO ERROROUT
	END
	SET @rc = 0
END

COMMIT TRANSACTION
exec master..nqp_sp_done @pidx, @stime
RETURN @rc 

ERROROUT:
ROLLBACK TRANSACTION
exec master..nqp_sp_error @pidx
RETURN @rc


GO


