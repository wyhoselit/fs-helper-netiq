IF OBJECT_ID ( 'dbo.CC_SyncEventsMode', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_SyncEventsMode]
GO





CREATE PROCEDURE [dbo].[CC_SyncEventsMode] @mgguid uniqueidentifier, @retrievalmode int output
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_SyncEventsMode: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @mt int, @stime int, @pidx int
EXEC master..nq_time @mt output
exec master..nqp_sp_try 'CC_SyncEventsMode', @pidx output, @stime output

DECLARE @mgserverRepopulationNeeded int
DECLARE @cachemanagerid int
DECLARE @lastretrievaltime int
DECLARE @modificationtime int
DECLARE @fullretrievalrequired int
DECLARE @localmgid int
DECLARE @mylastvsgmodrefreshtime int
DECLARE @fudgetime int
DECLARE @lastvsgmodrefreshtime int
DECLARE @additiontime_server int
DECLARE @fetchtrace_event int
DECLARE @rc int
SET @rc = -1
SET @fudgetime = 5
SET @cachemanagerid = 0
SET @lastretrievaltime = -1
SET @modificationtime = -1
SET @retrievalmode = -1
SET @localmgid = -1
SET @mgserverRepopulationNeeded = NULL
SET @fullretrievalrequired = NULL
SET @mylastvsgmodrefreshtime = NULL
SET @additiontime_server = -1

EXEC @rc = dbo.CC_GetGlobalPref 8000 , @fetchtrace_event output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	RAISERROR('failed dbo.GetGlobalPref GPREF_CC_FETCHTRACE_EVENT (8000).', 18, -1)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

SELECT @lastvsgmodrefreshtime = VSGModTimeLastRefreshTime_Event
	FROM dbo.CC_RefreshTime (NOLOCK)
IF (@@ERROR <> 0 OR @@ROWCOUNT <> 1)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncEventsMode: failed to SELECT VSGModTimeLastRefreshTime_Event.',
		18,-1)
	IF (@fetchtrace_event = 1)
	BEGIN
		INSERT INTO dbo.CC_FetchTrace_Event ([Time], SP_Name, Spot, Status, LocalMGID, 
			MGServerRepopulationNeeded, LastRetrievalTime_Event, 
			FullRetrievalRequired_Event, MyLastVSGModRefreshTime_Event,
			MAX_ModificationTime_Event, Additiontime_Server, Retrievalmode)
			VALUES (getdate(), 'CC_SyncEventsMode', 1, 'F', @localmgid, 
			@mgserverRepopulationNeeded, @lastretrievaltime,
			@fullretrievalrequired, @mylastvsgmodrefreshtime,
			@modificationtime, @additiontime_server, @retrievalmode)
	END
	RETURN -1
END


SELECT @mgserverRepopulationNeeded = MGServerRepopulationNeeded,
	@localmgid = LocalMGID
	FROM dbo.CC_ManagementGroup 
	WHERE MGGUID = @mgguid
IF (@mgserverRepopulationNeeded < 0 OR @localmgid < 0 OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncEventsMode: failed to get @mgserverRepopulationNeeded for @mgguid.',
		18,-1)
	IF (@fetchtrace_event = 1)
	BEGIN
		INSERT INTO dbo.CC_FetchTrace_Event ([Time], SP_Name, Spot, Status, LocalMGID, 
			MGServerRepopulationNeeded, LastRetrievalTime_Event, 
			FullRetrievalRequired_Event, MyLastVSGModRefreshTime_Event,
			MAX_ModificationTime_Event, Additiontime_Server, Retrievalmode)
			VALUES (getdate(), 'CC_SyncEventsMode', 2, 'F', @localmgid, 
			@mgserverRepopulationNeeded, @lastretrievaltime,
			@fullretrievalrequired, @mylastvsgmodrefreshtime,
			@modificationtime, @additiontime_server, @retrievalmode)
	END
	RETURN -1
END


SELECT @lastretrievaltime = LastRetrievalTime_Event,
	@fullretrievalrequired = FullRetrievalRequired_Event,
	@mylastvsgmodrefreshtime = MyLastVSGModRefreshTime_Event
	FROM dbo.CC_CMMGLastRetrievalTime_Event (NOLOCK)
	WHERE CacheManagerID = @cachemanagerid
	AND LocalMGID = @localmgid
IF (@@ERROR <> 0 OR @lastretrievaltime < 0 OR @fullretrievalrequired < 0 OR @@ROWCOUNT <> 1 OR @mylastvsgmodrefreshtime < 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncEventsMode: Failed to fetch last retrieval time for cache manager %d',
		18,-1, @cachemanagerid)
	IF (@fetchtrace_event = 1)
	BEGIN
		INSERT INTO dbo.CC_FetchTrace_Event ([Time], SP_Name, Spot, Status, LocalMGID, 
			MGServerRepopulationNeeded, LastRetrievalTime_Event, 
			FullRetrievalRequired_Event, MyLastVSGModRefreshTime_Event,
			MAX_ModificationTime_Event, Additiontime_Server, Retrievalmode)
			VALUES (getdate(), 'CC_SyncEventsMode', 3, 'F', @localmgid, 
			@mgserverRepopulationNeeded, @lastretrievaltime,
			@fullretrievalrequired, @mylastvsgmodrefreshtime,
			@modificationtime, @additiontime_server, @retrievalmode)
	END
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

SELECT @modificationtime = MAX(ModificationTime_Event)
	FROM dbo.CC_ViewCCSG_Modtime mt, dbo.CC_MGMember mb
	WHERE mb.LocalMGID = @localmgid
	AND mb.VSGID = mt.VSGID
	AND mb.Type  = mt.Type
IF (@@ERROR <> 0 OR @modificationtime < 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncEventsMode: Failed to fetch @modificationtime for cache manager %d, @localmgid %d.',
		18,-1, @cachemanagerid, @localmgid)
	IF (@fetchtrace_event = 1)
	BEGIN
		INSERT INTO dbo.CC_FetchTrace_Event ([Time], SP_Name, Spot, Status, LocalMGID, 
			MGServerRepopulationNeeded, LastRetrievalTime_Event, 
			FullRetrievalRequired_Event, MyLastVSGModRefreshTime_Event,
			MAX_ModificationTime_Event, Additiontime_Server, Retrievalmode)
			VALUES (getdate(), 'CC_SyncEventsMode', 4, 'F', @localmgid, 
			@mgserverRepopulationNeeded, @lastretrievaltime,
			@fullretrievalrequired, @mylastvsgmodrefreshtime,
			@modificationtime, @additiontime_server, @retrievalmode)
	END
	RETURN -1
END


SELECT @additiontime_server = MAX(ModificationTime)
	FROM dbo.CC_MGServer ms
	WHERE ms.LocalMGID = @localmgid
IF (@@ERROR <> 0 OR @additiontime_server < 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncEventsMode: Failed to fetch @modificationtime_server for cache manager %d, @localmgid %d, @additiontime_server %d.',
		18,-1, @cachemanagerid, @localmgid, @additiontime_server)
	IF (@fetchtrace_event = 1)
	BEGIN
		INSERT INTO dbo.CC_FetchTrace_Event ([Time], SP_Name, Spot, Status, LocalMGID, 
			MGServerRepopulationNeeded, LastRetrievalTime_Event, 
			FullRetrievalRequired_Event, MyLastVSGModRefreshTime_Event,
			MAX_ModificationTime_Event, Additiontime_Server, Retrievalmode)
			VALUES (getdate(), 'CC_SyncEventsMode', 5, 'F', @localmgid, 
			@mgserverRepopulationNeeded, @lastretrievaltime,
			@fullretrievalrequired, @mylastvsgmodrefreshtime,
			@modificationtime, @additiontime_server, @retrievalmode)
	END
	RETURN -1
END

IF (@modificationtime > (@mylastvsgmodrefreshtime - @fudgetime)
	OR @additiontime_server > (@mylastvsgmodrefreshtime - @fudgetime))
BEGIN
	SET @retrievalmode = 1
	
	
END
ELSE
BEGIN
	
	SET @retrievalmode = 2
	UPDATE dbo.CC_CMMGLastRetrievalTime_Event
		SET	LastRetrievalTime_Event = @mt,
			MyLastVSGModRefreshTime_Event = @lastvsgmodrefreshtime
		WHERE CacheManagerID = @cachemanagerid
		AND LocalMGID = @localmgid
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_SyncEventsMode: Fail to update last retrieval time for cache manager %d @localmgid %d.',
			18,-1, @cachemanagerid, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END
END

GOTO OKOUT

ERROROUT:
exec master..nqp_sp_error @pidx
IF (@fetchtrace_event = 1)
BEGIN
	INSERT INTO dbo.CC_FetchTrace_Event ([Time], SP_Name, Spot, Status, LocalMGID, 
		MGServerRepopulationNeeded, LastRetrievalTime_Event, 
		FullRetrievalRequired_Event, MyLastVSGModRefreshTime_Event,
		MAX_ModificationTime_Event, Additiontime_Server, Retrievalmode)
		VALUES (getdate(), 'CC_SyncEventsMode', 6, 'F', @localmgid, 
		@mgserverRepopulationNeeded, @lastretrievaltime,
		@fullretrievalrequired, @mylastvsgmodrefreshtime,
		@modificationtime, @additiontime_server, @retrievalmode)
END
RETURN @rc

OKOUT:
IF (@fetchtrace_event = 1)
BEGIN
	INSERT INTO dbo.CC_FetchTrace_Event ([Time], SP_Name, Spot, Status, LocalMGID, 
		MGServerRepopulationNeeded, LastRetrievalTime_Event, 
		FullRetrievalRequired_Event, MyLastVSGModRefreshTime_Event,
		MAX_ModificationTime_Event, Additiontime_Server, Retrievalmode)
		VALUES (getdate(), 'CC_SyncEventsMode', 7, 'S', @localmgid, 
		@mgserverRepopulationNeeded, @lastretrievaltime,
		@fullretrievalrequired, @mylastvsgmodrefreshtime,
		@modificationtime, @additiontime_server, @retrievalmode)
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


