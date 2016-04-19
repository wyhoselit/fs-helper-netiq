IF OBJECT_ID ( 'dbo.CC_SyncObjTypesMode', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_SyncObjTypesMode]
GO




CREATE PROCEDURE [dbo].[CC_SyncObjTypesMode] @mgguid uniqueidentifier, @retrievalmode int output
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_SyncObjTypesMode: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @mt int, @stime int, @pidx int
EXEC master..nq_time @mt output
exec master..nqp_sp_try 'CC_SyncObjTypesMode', @pidx output, @stime output

DECLARE @mgserverRepopulationNeeded int
DECLARE @cachemanagerid int
DECLARE @lastretrievaltime int
DECLARE @modificationtime int
DECLARE @fullretrievalrequired int
DECLARE @localmgid int
DECLARE @fudgetime int
DECLARE @rc int
        SET @rc = 0
        SET @fudgetime = 5
        SET @cachemanagerid = 0
        SET @lastretrievaltime = -1
        SET @modificationtime = -1
        SET @retrievalmode = -1
        SET @localmgid = -1

SELECT @mgserverRepopulationNeeded = MGServerRepopulationNeeded,
	@localmgid = LocalMGID
	FROM dbo.CC_ManagementGroup 
	WHERE MGGUID = @mgguid
IF (@mgserverRepopulationNeeded < 0 OR @localmgid < 0 OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncObjTypesMode: failed to get @mgserverRepopulationNeeded for @mgguid.',
		18,-1)
	RETURN -1
END

SELECT @lastretrievaltime = LastRetrievalTime_ObjType,
	@fullretrievalrequired = FullRetrievalRequired_ObjType
	FROM dbo.CC_CMMGLastRetrievalTime_ObjType
	WHERE CacheManagerID = @cachemanagerid
	AND LocalMGID = @localmgid
IF (@@ERROR <> 0 OR @lastretrievaltime < 0 OR @fullretrievalrequired < 0 OR @@ROWCOUNT <> 1)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncObjTypesMode: Failed to fetch last retrieval time for cache manager %d',
		18,-1, @cachemanagerid)
	RETURN -1
END




IF (@mgserverRepopulationNeeded = 1)
BEGIN
	SET @retrievalmode = 2
	GOTO OKOUT
END

IF (@fullretrievalrequired = 1)
BEGIN
	SET @retrievalmode = 3
	GOTO OKOUT
END


SET @lastretrievaltime = @lastretrievaltime - @fudgetime





SELECT @modificationtime = MAX(o.ModificationTime)
	FROM dbo.Object o, dbo.CC_MGServer ms
	WHERE o.ModificationTime > @lastretrievaltime
	AND ms.LocalMGID = @localmgid
	AND o.RootSrvObjID = ms.SrvObjID
	AND o.Status & 0x08000000 <> 0
IF (@@ERROR <> 0 OR @modificationtime < 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncObjTypesMode: Failed to get max @modificationtime for cache manager %d, @localmgid %d.',
		18,-1, @cachemanagerid, @localmgid)
	RETURN -1
END


DECLARE @additiontime_server int
SELECT @additiontime_server = MAX(ModificationTime)
	FROM dbo.CC_MGServer ms
	WHERE ms.LocalMGID = @localmgid
	AND ModificationTime > @lastretrievaltime  
IF (@@ERROR <> 0 OR @additiontime_server < 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncObjTypesMode: Failed to fetch @additiontime_server for cache manager %d, @localmgid %d, @additiontime_server %d.',
		18,-1, @cachemanagerid, @localmgid, @additiontime_server)
	RETURN -1
END

IF (@modificationtime IS NULL)    SET @modificationtime = 0
IF (@additiontime_server IS NULL) SET @additiontime_server = 0

IF (       @modificationtime    > @lastretrievaltime
	OR @additiontime_server > @lastretrievaltime)
BEGIN
	SET @retrievalmode = 3
END
ELSE
BEGIN
	
	SET @retrievalmode = 2
	UPDATE dbo.CC_CMMGLastRetrievalTime_ObjType
		SET	LastRetrievalTime_ObjType = @mt
		WHERE CacheManagerID = @cachemanagerid
		AND LocalMGID = @localmgid
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_SyncObjTypesMode: Fail to update last retrieval time for cache manager %d @localmgid %d.',
			18,-1, @cachemanagerid, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END
END

GOTO OKOUT

ERROROUT:
exec master..nqp_sp_error @pidx
RETURN @rc

OKOUT:
exec master..nqp_sp_done @pidx, @stime
RETURN 0



GO


