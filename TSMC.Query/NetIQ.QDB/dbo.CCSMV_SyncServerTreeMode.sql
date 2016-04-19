IF OBJECT_ID ( 'dbo.CCSMV_SyncServerTreeMode', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CCSMV_SyncServerTreeMode]
GO




CREATE PROCEDURE [dbo].[CCSMV_SyncServerTreeMode] @retrievalmode int output
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CCSMV_SyncServerTreeMode: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CCSMV_SyncServerTreeMode', @pidx output, @stime output

DECLARE @cachemanagerid int
DECLARE @lastretrievaltime int
DECLARE @modificationtime_vh int
DECLARE @modificationtime_o  int
DECLARE @modificationtime_sft int
DECLARE @fullretrievalrequired int

SET @cachemanagerid = 0
SET @lastretrievaltime = -1
SET @retrievalmode = -1

DECLARE @datasourcename VARCHAR(255)
SELECT @datasourcename = ValueStr FROM dbo.CC_Parameter WHERE ParamName = 'DataSourceName'
IF (@datasourcename IS NULL OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CCSMV_SyncServerTreeMode: failed to find @datasourcename.',
		18,-1)
	RETURN -1
END

SELECT  @lastretrievaltime = LastRetrievalTime, 
	
	@fullretrievalrequired = FullRetrievalRequired
	FROM dbo.CC_CMLastModFetchTime
	WHERE CacheManagerID = @cachemanagerid
	AND TableName = 'SMV Server Tree'
IF (@@ERROR <> 0 OR @lastretrievaltime < 0 OR @@ROWCOUNT <> 1)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CCSMV_SyncServerTreeMode: Failed to fetch last retrieval time for cache manager %d',
		18,-1, @cachemanagerid)
	RETURN -1
END

SELECT @modificationtime_vh = MAX(vh.ModificationTime)
	FROM dbo.ViewHierarchy vh, dbo.Object o, dbo.CCSMV_ServerForTree sft
	WHERE sft.SrvObjID = o.RootSrvObjID 
	AND o.ObjID = vh.ObjID
	
	AND vh.ViewID = 0
IF (@@ERROR <> 0 OR @modificationtime_vh < 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CCSMV_SyncServerTreeMode: Failed to fetch max modification time for cache manager %d',
		18,-1, @cachemanagerid)
	RETURN -1
END

SELECT @modificationtime_o = MAX(o.ModificationTime)
	FROM dbo.ViewHierarchy vh, dbo.Object o, dbo.CCSMV_ServerForTree sft
	WHERE sft.SrvObjID = o.RootSrvObjID 
IF (@@ERROR <> 0 OR @modificationtime_o < 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CCSMV_SyncServerTreeMode: Failed to fetch max modification time for cache manager %d',
		18,-1, @cachemanagerid)
	RETURN -1
END

SELECT @modificationtime_sft = MAX(sft.InsertionTime)
	FROM dbo.CCSMV_ServerForTree sft
IF (@@ERROR <> 0 OR @modificationtime_sft < 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CCSMV_SyncServerTreeMode: Failed to fetch max CCSMV_ServerForTree insertion time for cache manager %d',
		18,-1, @cachemanagerid)
	RETURN -1
END

IF (@fullretrievalrequired = 1)
BEGIN
	SET @retrievalmode = 3
END
ELSE IF (  @modificationtime_vh  > @lastretrievaltime 
	OR @modificationtime_o   > @lastretrievaltime
	OR @modificationtime_sft > @lastretrievaltime)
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


