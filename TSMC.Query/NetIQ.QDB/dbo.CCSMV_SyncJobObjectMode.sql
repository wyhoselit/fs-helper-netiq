IF OBJECT_ID ( 'dbo.CCSMV_SyncJobObjectMode', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CCSMV_SyncJobObjectMode]
GO











CREATE PROCEDURE [dbo].[CCSMV_SyncJobObjectMode] @retrievalmode int output
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CCSMV_SyncJobObjectMode: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CCSMV_SyncJobObjectMode', @pidx output, @stime output

DECLARE @cachemanagerid int
DECLARE @lastretrievaltime int
DECLARE @modificationtime int
DECLARE @fullretrievalrequired int

SET @cachemanagerid = 0
SET @lastretrievaltime = -1
SET @retrievalmode = -1

DECLARE @datasourcename VARCHAR(255)
SELECT @datasourcename = ValueStr FROM dbo.CC_Parameter WHERE ParamName = 'DataSourceName'
IF (@datasourcename IS NULL OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CCSMV_SyncJobObjectMode: failed to find @datasourcename.',
		18,-1)
	RETURN -1
END

SELECT  @lastretrievaltime = LastRetrievalTime, 
	@modificationtime = ModificationTime, 
	@fullretrievalrequired = FullRetrievalRequired
	FROM dbo.CC_CMLastModFetchTime
	WHERE CacheManagerID = @cachemanagerid
	AND TableName = 'JobObject'
IF (@@ERROR <> 0 OR @lastretrievaltime < 0 OR @@ROWCOUNT <> 1)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CCSMV_SyncJobObjectMode: Failed to fetch last retrieval time for cache manager %d',
		18,-1, @cachemanagerid)
	RETURN -1
END

IF (@fullretrievalrequired = 1)
BEGIN
	SET @retrievalmode = 3
END
ELSE IF (@modificationtime > @lastretrievaltime)
BEGIN
	SET @retrievalmode = 1
END
ELSE
BEGIN
	SET @retrievalmode = 2
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


