IF OBJECT_ID ( 'dbo.CC_SyncServersMode', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_SyncServersMode]
GO





CREATE PROCEDURE [dbo].[CC_SyncServersMode] 
	@mgguid uniqueidentifier, 
	@retrievalmode int output,
	@cachemanagerid int = 0
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_SyncServersMode: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @mt int, @stime int, @pidx int
EXEC master..nq_time @mt output
exec master..nqp_sp_try 'CC_SyncServersMode', @pidx output, @stime output

DECLARE @mgserverRepopulationNeeded int
DECLARE @lastretrievaltime int
DECLARE @localmgid int
DECLARE @mgguidstr varchar(255)
DECLARE @modificationtime int
DECLARE @modificationtime_mgserver int
DECLARE @modificationtime_event int
DECLARE @modificationtime_job int
DECLARE @fullretrievalrequired int
DECLARE @mylastvsgmodrefreshtime int
DECLARE @fudgetime int
DECLARE @lastvsgmodrefreshtime int
DECLARE @rc int
SET @rc = -1

SELECT @lastvsgmodrefreshtime = VSGModTimeLastRefreshTime_Server
	FROM dbo.CC_RefreshTime (NOLOCK)
IF (@@ERROR <> 0 OR @@ROWCOUNT <> 1)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncServersMode: failed to SELECT VSGModTimeLastRefreshTime_Server.',
		18,-1)
	RETURN -1
END
SET @fudgetime = 5

SET @lastretrievaltime = -1
SET @retrievalmode = -1

SELECT @localmgid = LocalMGID FROM dbo.CC_ManagementGroup WHERE MGGUID = @mgguid
IF (@localmgid < 1 OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	SET @mgguidstr = cast(@mgguid AS varchar(36))
	RAISERROR('CC_SyncServersMode: failed to find @localmgid for MGGUID %s.',
		18,-1, @mgguidstr)
	RETURN -1
END



SELECT @lastretrievaltime = LastRetrievalTime_Server,
	@fullretrievalrequired = FullRetrievalRequired_Server,
	@mylastvsgmodrefreshtime = MyLastVSGModRefreshTime_Server
	FROM dbo.CC_CMMGLastRetrievalTime_Server (NOLOCK)
	WHERE CacheManagerID = @cachemanagerid
	AND LocalMGID = @localmgid
IF (@@ERROR <> 0 OR @lastretrievaltime < 0 OR @fullretrievalrequired < 0 OR @@ROWCOUNT <> 1 OR @mylastvsgmodrefreshtime < 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncServersMode: Failed to fetch last retrieval time for cache manager %d',
		18,-1, @cachemanagerid)
	RETURN -1
END

SELECT @mgserverRepopulationNeeded = MGServerRepopulationNeeded 
	FROM dbo.CC_ManagementGroup 
	WHERE MGGUID = @mgguid
IF (@mgserverRepopulationNeeded < 0 OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncServersMode: failed to get @mgserverRepopulationNeeded for @mgguid.',
		18,-1)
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

SELECT @modificationtime = MAX(ModificationTime_Server)
	FROM dbo.CC_ViewCCSG_Modtime mt, dbo.CC_MGMember mb
	WHERE mb.LocalMGID = @localmgid
	AND mb.VSGID = mt.VSGID
	AND mb.Type  = mt.Type
IF (@@ERROR <> 0 OR @modificationtime < 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncServersMode: Failed to fetch @modificationtime for cache manager %d, @localmgid %d',
		18,-1, @cachemanagerid, @localmgid)
	RETURN -1
END




UPDATE dbo.CC_MGServer 
	SET ModificationTime_Job = @mylastvsgmodrefreshtime+1
		
	FROM dbo.CC_MGServer s, dbo.Job j, dbo.JobObject jo
	WHERE s.LocalMGID = @localmgid
	AND   j.JobID     = jo.JobID
	AND   s.SrvObjID  = jo.RootSrvObjID
	AND   j.ModificationTime > (@mylastvsgmodrefreshtime-@fudgetime)
		
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_SyncServersMode: Fail to UPDATE CC_MGServer ModificationTime for updated events in @localmgid(%d) cache manager %d',
		18,-1, @localmgid, @cachemanagerid)
	RETURN -1
END

UPDATE dbo.CC_MGServer 
	SET ModificationTime_Event = @mylastvsgmodrefreshtime+1 
	FROM dbo.CC_MGServer s, dbo.Event e
	WHERE s.LocalMGID = @localmgid
	AND s.SrvObjID = e.RootSrvObjID
	AND e.Status & 0x80000000 = 0
	AND e.ModificationTime >= (@mylastvsgmodrefreshtime - @fudgetime)
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_SyncServersMode: Fail to UPDATE CC_MGServer ModificationTime for updated events in @localmgid(%d) cache manager %d',
		18,-1, @localmgid, @cachemanagerid)
	RETURN -1
END


SELECT  @modificationtime_mgserver = MAX(ModificationTime), 
	@modificationtime_event    = MAX(ModificationTime_Event), 
	@modificationtime_job      = MAX(ModificationTime_Job)
	FROM dbo.CC_MGServer
	WHERE LocalMGID = @localmgid
IF (@@ERROR <> 0 OR @modificationtime_mgserver < 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncServersMode: Failed to fetch @modificationtime_mgserver for cache manager %d, @localmgid %d',
		18,-1, @cachemanagerid, @localmgid)
	RETURN -1
END

IF (@modificationtime_mgserver > @modificationtime)
BEGIN
	SET @modificationtime = @modificationtime_mgserver
END
IF (@modificationtime_event > @modificationtime)
BEGIN
	SET @modificationtime = @modificationtime_event
END
IF (@modificationtime_job > @modificationtime)
BEGIN
	SET @modificationtime = @modificationtime_job
END


IF (@modificationtime > (@mylastvsgmodrefreshtime - @fudgetime))
BEGIN
	SET @retrievalmode = 1
END
ELSE
BEGIN
	
	SET @retrievalmode = 2
	UPDATE dbo.CC_CMMGLastRetrievalTime_Server
		SET LastRetrievalTime_Server = @mt,
			MyLastVSGModRefreshTime_Server = @lastvsgmodrefreshtime
		WHERE CacheManagerID = @cachemanagerid
		AND LocalMGID = @localmgid
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_SyncServersMode: Fail to update last retrieval time for cache manager %d @localmgid %d.',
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


