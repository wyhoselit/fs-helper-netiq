IF OBJECT_ID ( 'dbo.CC_SyncComputersMode', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_SyncComputersMode]
GO


CREATE PROCEDURE dbo.CC_SyncComputersMode @retrievalmode int output
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_SyncComputersMode: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_SyncComputersMode', @pidx output, @stime output

DECLARE @cachemanagerid int
DECLARE @lastretrievaltime int
DECLARE @modificationtime_ot int
DECLARE @modificationtime_o  int
DECLARE @fullretrievalrequired int

SET @cachemanagerid = 0
SET @lastretrievaltime = -1
SET @retrievalmode = -1


SELECT  @lastretrievaltime = LastRetrievalTime, 
	
	@fullretrievalrequired = FullRetrievalRequired
	FROM dbo.CC_CMLastModFetchTime
	WHERE CacheManagerID = @cachemanagerid
	AND TableName = 'Computer'
IF (@@ERROR <> 0 OR @lastretrievaltime < 0 OR @@ROWCOUNT <> 1)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncComputersMode: Failed to fetch last retrieval time for cache manager %d',
		18,-1, @cachemanagerid)
	RETURN -1
END

SELECT @modificationtime_o = MAX(o.ModificationTime)
	FROM dbo.Object o
IF (@@ERROR <> 0 OR @modificationtime_o < 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncComputersMode: Failed to fetch max modification time for cache manager %d',
		18,-1, @cachemanagerid)
	RETURN -1
END


IF (@fullretrievalrequired = 1)
BEGIN
	SET @retrievalmode = 3
END
ELSE IF (@modificationtime_o   > @lastretrievaltime)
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


