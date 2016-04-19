IF OBJECT_ID ( 'dbo.CC_SyncObjectContent', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_SyncObjectContent]
GO

CREATE PROCEDURE dbo.CC_SyncObjectContent @retrievalmode_p int = 1
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_SyncObjectContent: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @mt int, @stime int, @pidx int
EXEC master..nq_time @mt output
exec master..nqp_sp_try 'CC_SyncObjectContent', @pidx output, @stime output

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

Declare @MaxTypeID int

EXEC @rc = dbo.CC_SyncObjectContentMode @retrievalmode output
IF (@rc <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncObjectContent: failed to call CC_SyncObjectContentMode @retrievalmode',
		18,-1)
	RETURN -1
END

IF ((@retrievalmode = 0 OR @retrievalmode = 3) AND (@retrievalmode_p = 1 OR @retrievalmode_p = 2))
	
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncObjectContent: Mode has changed to CompleteRetrieval since cache manager called CCSMV_SyncServerTreeMode',
		18,-1)
	RETURN -1
END

DECLARE @datasourcename VARCHAR(255)
SELECT @datasourcename = ValueStr FROM dbo.CC_Parameter WHERE ParamName = 'DataSourceName'
IF (@datasourcename IS NULL OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncObjectContent: failed to find @datasourcename.',
		18,-1)
	RETURN -1
END

SELECT @lastretrievaltime = LastRetrievalTime,
	@MaxTypeID = ModificationTime
	FROM dbo.CC_CMLastModFetchTime
	WHERE CacheManagerID = @cachemanagerid
	AND TableName = 'ObjectContent'
IF (@@ERROR <> 0 OR @lastretrievaltime < 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncObjectContent: Failed to fetch last retrieval time for cache manager %d',
		18,-1, @cachemanagerid)
	RETURN -1
END

BEGIN TRANSACTION

UPDATE dbo.CC_CMLastModFetchTime
 	SET LastRetrievalTime = @mt-5 
	WHERE CacheManagerID = @cachemanagerid
	AND TableName = 'ObjectContent'
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_SyncObjectContent: Fail to UPDATE LastRetrievalTime for CMID %d.',
		18,-1, @cachemanagerid)
	SET @rc = -1
	GOTO ERROROUT
END
SET @rc = 0

IF (@retrievalmode_p = 0 OR @retrievalmode_p = 3)
BEGIN
	
	exec dbo.CC_ObjectContentFullFetch
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_SyncObjectContent: Fail to full retrieve for cache manager %d',
			18,-1, @cachemanagerid)
		SET @rc = -1
		GOTO ERROROUT
	END
	UPDATE dbo.CC_CMLastModFetchTime
		SET	FullRetrievalRequired = 0 
	WHERE CacheManagerID = @cachemanagerid
	AND TableName='ObjectContent'
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_SyncObjectContent: Fail to UPDATE CC_CMLastModFetchTime for cache manager %d, TableName(''SMV Server Tree'')',
			18,-1, @cachemanagerid)
		SET @rc = -1
		GOTO ERROROUT
	END
	SET @rc = 0
	GOTO OKOUT
END

ELSE 
BEGIN
	
	
	

	exec dbo.CC_ObjectContentIncrFetch @lastretrievaltime, @MaxTypeID
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_SyncObjectContent: Fail to incrementally retrieve for cache manager %d, @lastretrievaltime(%d).',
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
select @MaxTypeID = MAX(TypeID)
from ObjectType

UPDATE dbo.CC_CMLastModFetchTime
		SET	ModificationTime = @MaxTypeID
	WHERE CacheManagerID = @cachemanagerid
	And TableName = 'ObjectContent'

COMMIT TRANSACTION
exec master..nqp_sp_done @pidx, @stime
RETURN @rc 


GO


