IF OBJECT_ID ( 'dbo.CC_SyncJobsMode', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_SyncJobsMode]
GO





CREATE PROCEDURE [dbo].[CC_SyncJobsMode] @mgguid uniqueidentifier, @retrievalmode int output
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_SyncJobsMode: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @mt int, @stime int, @pidx int
EXEC master..nq_time @mt output
exec master..nqp_sp_try 'CC_SyncJobsMode', @pidx output, @stime output

DECLARE @mgserverRepopulationNeeded int
DECLARE @cachemanagerid int
DECLARE @lastretrievaltime int
DECLARE @fullretrievalrequired int
DECLARE @mylastvsgmodrefreshtime int
DECLARE @fudgetime int
DECLARE @lastvsgmodrefreshtime int
DECLARE @rc int
DECLARE @localmgid int
DECLARE @modificationtime int
SET @rc = -1

SELECT @lastvsgmodrefreshtime = VSGModTimeLastRefreshTime_Job
	FROM dbo.CC_RefreshTime (NOLOCK)
IF (@@ERROR <> 0 OR @@ROWCOUNT <> 1)
BEGIN
	RAISERROR('CC_SyncJobsMode: failed to SELECT VSGModTimeLastRefreshTime_Job(%d).',
		18,-1, @lastvsgmodrefreshtime)
	SET @rc = -1
	GOTO ERROROUT
END
SET @fudgetime = 5

SET @cachemanagerid = 0
SET @lastretrievaltime = -1
SET @retrievalmode = -1

SELECT @mgserverRepopulationNeeded = MGServerRepopulationNeeded,
	@localmgid = LocalMGID
	FROM dbo.CC_ManagementGroup 
	WHERE MGGUID = @mgguid
IF (@mgserverRepopulationNeeded < 0 OR @localmgid < 0 OR @@ERROR <> 0)
BEGIN
	RAISERROR('CC_SyncJobsMode: failed to get @mgserverRepopulationNeeded for @mgguid.',
		18,-1)
	SET @rc = -1
	GOTO ERROROUT
END


SELECT @lastretrievaltime = LastRetrievalTime_Job,
	@fullretrievalrequired = FullRetrievalRequired_Job,
	@mylastvsgmodrefreshtime = MyLastVSGModRefreshTime_Job
	FROM dbo.CC_CMMGLastRetrievalTime_Job (NOLOCK)
	WHERE CacheManagerID = @cachemanagerid
	AND LocalMGID = @localmgid
IF (@@ERROR <> 0 OR @lastretrievaltime < 0 OR @fullretrievalrequired < 0 OR @@ROWCOUNT <> 1 OR @mylastvsgmodrefreshtime < 0)
BEGIN
	RAISERROR('CC_SyncJobsMode: Failed to fetch last retrieval time for cache manager %d @localmgid (%d)with @lastretrievaltime (%d), @fullretrievalrequired(%d), @mylastvsgmodrefreshtime(%d).',
		18,-1, @cachemanagerid, @localmgid, @lastretrievaltime, @fullretrievalrequired, @mylastvsgmodrefreshtime)
	SET @rc = -1
	GOTO ERROROUT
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

SELECT @modificationtime = MAX(ModificationTime_Job)
	FROM dbo.CC_ViewCCSG_Modtime mt, dbo.CC_MGMember mb
	WHERE mb.LocalMGID = @localmgid
	AND mb.VSGID = mt.VSGID
	AND mb.Type  = mt.Type
IF (@@ERROR <> 0 OR @modificationtime < 0)
BEGIN
	RAISERROR('CC_SyncJobsMode: Failed to fetch Job @modificationtime for cache manager %d, @localmgid %d.',
		18,-1, @cachemanagerid, @localmgid)
	SET @rc = -1
	GOTO ERROROUT
END


DECLARE @additiontime_server int
SELECT @additiontime_server = MAX(ModificationTime)
	FROM dbo.CC_MGServer ms
	WHERE ms.LocalMGID = @localmgid
IF (@@ERROR <> 0 OR @additiontime_server < 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncJobsMode: Failed to fetch @modificationtime_server for cache manager %d, @localmgid %d, @additiontime_server %d.',
		18,-1, @cachemanagerid, @localmgid, @additiontime_server)
	SET @rc = -1
	GOTO ERROROUT
END

IF (@modificationtime > (@mylastvsgmodrefreshtime - @fudgetime)
	OR @additiontime_server > (@mylastvsgmodrefreshtime - @fudgetime))
BEGIN
	SET @retrievalmode = 1
	
	
	
END
ELSE
BEGIN
	
	SET @retrievalmode = 2
	UPDATE dbo.CC_CMMGLastRetrievalTime_Job
		SET	LastRetrievalTime_Job       = @mt,
			MyLastVSGModRefreshTime_Job = @lastvsgmodrefreshtime
		WHERE CacheManagerID = @cachemanagerid
		AND LocalMGID = @localmgid
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_SyncJobsMode: Fail to update last retrieval time for cache manager %d @localmgid %d.',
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


