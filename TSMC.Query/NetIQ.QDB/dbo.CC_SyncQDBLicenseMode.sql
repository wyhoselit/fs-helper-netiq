IF OBJECT_ID ( 'dbo.CC_SyncQDBLicenseMode', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_SyncQDBLicenseMode]
GO




CREATE PROCEDURE [dbo].[CC_SyncQDBLicenseMode] @retrievalmode int output
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_SyncQDBLicenseMode: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_SyncQDBLicenseMode', @pidx output, @stime output

DECLARE @cachemanagerid int
DECLARE @lastretrievaltime int
DECLARE @modificationtime int
DECLARe @fullretrievalrequired int

SET @cachemanagerid = 0
SET @lastretrievaltime = -1
SET @retrievalmode = 2


SELECT @lastretrievaltime = LastRetrievalTime, 
	@modificationtime = ModificationTime,
	@fullretrievalrequired = FullRetrievalRequired
	FROM dbo.CC_CMLastModFetchTime
	WHERE CacheManagerID = @cachemanagerid
	AND TableName = 'licensekey'
IF (@@ERROR <> 0 OR @lastretrievaltime < 0 OR @@ROWCOUNT = 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncQDBLicenseMode: Failed to fetch last retrieval time for cache manager %d',
		18,-1, @cachemanagerid)
	RETURN -1
END

IF (@fullretrievalrequired = 1 OR @modificationtime > @lastretrievaltime)
BEGIN
	SET @retrievalmode = 3 
END
ELSE
BEGIN
	SET @retrievalmode = 2 
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


