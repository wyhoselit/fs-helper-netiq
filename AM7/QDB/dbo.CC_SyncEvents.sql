IF OBJECT_ID ( 'dbo.CC_SyncEvents', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_SyncEvents]
GO




CREATE PROCEDURE [dbo].[CC_SyncEvents] @mgguid uniqueidentifier, @retrievalmode_p int = 1
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_SyncEvents: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @mt int, @stime int, @pidx int
EXEC master..nq_time @mt output
exec master..nqp_sp_try 'CC_SyncEvents', @pidx output, @stime output

DECLARE @rc int
DECLARE @cachemanagerid int
DECLARE @lastretrievaltime int
DECLARE @modificationtime int
DECLARE @fullretrievalrequired int
DECLARE @localmgid int
DECLARE @mgserverRepopulationNeeded int
DECLARE @retrievalmode int
DECLARE @fudgetime int
SET @fudgetime = 5
DECLARE @mylastvsgmodrefreshtime int
DECLARE @lastvsgmodrefreshtime int
DECLARE @ASSERT int
DECLARE @mgguidstr varchar(36)
DECLARE @eventfilter int
DECLARE @repver nvarchar(256)
DECLARE @ccpatchver nvarchar(256)
Declare @IsQDBNewVer int

SET @ASSERT = 1
SET @modificationtime = 0
SET @rc = -1
SET @cachemanagerid = 0
SET @lastretrievaltime = -1
SET @localmgid = -1
SET @mgserverRepopulationNeeded = -1
SET @retrievalmode = 0


EXEC CC_FetchCCQDBPatchVersion @repver output, @ccpatchver output
SELECT @IsQDBNewVer = 0
IF @repver >= '6.5' AND @ccpatchver >= '6.5'
BEGIN
	SELECT @IsQDBNewVer = 1
END



SELECT @IsQDBNewVer = 1


SELECT @lastvsgmodrefreshtime = VSGModTimeLastRefreshTime_Event
	FROM dbo.CC_RefreshTime (NOLOCK)
IF (@@ERROR <> 0 OR @@ROWCOUNT <> 1 OR @lastvsgmodrefreshtime < 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncEvents: failed to SELECT VSGModTimeLastRefreshTime_Event @lastvsgmodrefreshtime %d.',
		18,-1, @lastvsgmodrefreshtime)
	RETURN -1
END


SELECT @localmgid = LocalMGID, @eventfilter = EventFilterType
	FROM dbo.CC_ManagementGroup WHERE MGGUID = @mgguid
IF (@localmgid < 1 OR @@ERROR <> 0 OR @eventfilter < 0 or @eventfilter > 2)
BEGIN
	exec master..nqp_sp_error @pidx
	SET @mgguidstr = cast(@mgguid AS varchar(36))
	RAISERROR('CC_SyncEvents: failed to find @localmgid (%d), @eventfilter (%d) for MGGUID %s.',
		18,-1, @localmgid, @eventfilter, @mgguidstr)
	RETURN -1
END

SELECT @mgserverRepopulationNeeded = MGServerRepopulationNeeded 
	FROM dbo.CC_ManagementGroup 
	WHERE LocalMGID = @localmgid
IF (@mgserverRepopulationNeeded < 0 OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncEvents: failed to get @mgserverRepopulationNeeded for @localmgid %d.',
		18,-1, @localmgid)
	RETURN -1
END

IF (@lastvsgmodrefreshtime = 0) 
BEGIN
	IF (@mgserverRepopulationNeeded = 1) 
	BEGIN
		RAISERROR('CC_SyncEvents: MG servers are not done population yet please wait for cache manager to try again.',
			18,-1)
		RETURN -1
	END
	IF (@retrievalmode_p <> 0)
	BEGIN
		RAISERROR('CC_SyncEvents: @retrievalmode_p(%d) should be 0 when @lastvsgmodrefreshtime = 0 for @localmgid %d.',
			18,-1, @retrievalmode_p, @localmgid)
		RETURN -1
	END
END

DECLARE @datasourcename VARCHAR(255)
SELECT @datasourcename = ValueStr FROM dbo.CC_Parameter WHERE ParamName = 'DataSourceName'
IF (@datasourcename IS NULL OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncEvents: failed to find @datasourcename.',
		18,-1)
	RETURN -1
END


EXEC @rc = dbo.CC_SyncEventsMode @mgguid, @retrievalmode output
IF (@rc <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	SET @mgguidstr = cast(@mgguid AS varchar(36))
	RAISERROR('CC_SyncEvents: failed to find @retrievalmode for MGGUID %s.',
		18,-1, @mgguidstr)
	RETURN -1
END
IF (@retrievalmode = 3 AND @retrievalmode_p = 1) 
BEGIN
	
	

	exec master..nqp_sp_done @pidx, @stime
	SET @mgguidstr = cast(@mgguid AS varchar(36))
	RAISERROR('CC_SyncEvents: Mode has changed to CompleteRetrieval since last time cache manager called CC_SyncEventsMode for MGGUID %s.',
		10,-1, @mgguidstr)
	RETURN 0
END


IF (@retrievalmode = 2 AND @retrievalmode_p = 1)
	
	

BEGIN
	
	exec master..nqp_sp_done @pidx, @stime
	SET @mgguidstr = cast(@mgguid AS varchar(36))
	RAISERROR('CC_SyncEvents: a MG server epopulation is requested since last time cache manager called CC_SyncEventsMode for MGGUID %s.',
		10,-1, @mgguidstr)
	RETURN 0
END


SELECT @lastretrievaltime = LastRetrievalTime_Event,
	@fullretrievalrequired = FullRetrievalRequired_Event,
	@mylastvsgmodrefreshtime = MyLastVSGModRefreshTime_Event
	FROM dbo.CC_CMMGLastRetrievalTime_Event
	WHERE CacheManagerID = @cachemanagerid
	AND LocalMGID = @localmgid
IF (@@ERROR <> 0 OR @lastretrievaltime < 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncEvents: Failed to fetch last retrieval time for @localmgid(%d), @lastretrievaltime(%d), cache manager %d',
		18,-1, @localmgid, @lastretrievaltime, @cachemanagerid)
	RETURN -1
END


SELECT @modificationtime = MAX(ModificationTime_Event)
	FROM dbo.CC_ViewCCSG_Modtime mt, dbo.CC_MGMember mb
	WHERE mb.LocalMGID = @localmgid
	AND mb.VSGID = mt.VSGID
	AND mb.Type  = mt.Type
IF (@@ERROR <> 0 OR @modificationtime < 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncEvents: Failed to fetch @modificationtime for cache manager %d',
		18,-1, @cachemanagerid)
	RETURN -1
END


DECLARE @additiontime_server int
SELECT @additiontime_server = MAX(ModificationTime)
	FROM dbo.CC_MGServer ms
	WHERE ms.LocalMGID = @localmgid
IF (@@ERROR <> 0 OR @additiontime_server < 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncEvents: Failed to fetch @modificationtime_server for cache manager %d, @localmgid %d, @additiontime_server %d.',
		18,-1, @cachemanagerid, @localmgid, @additiontime_server)
	RETURN -1
END

DECLARE @c1serveritymin int
DECLARE @c1serveritymax int
DECLARE @c2serveritymin int
DECLARE @c2serveritymax int
DECLARE @c3serveritymin int
DECLARE @c3serveritymax int
DECLARE @c4serveritymin int
DECLARE @c4serveritymax int
DECLARE @mytime datetime
SELECT @c1serveritymin = val FROM dbo.GlobalPref WHERE id=5
SELECT @c1serveritymax = val FROM dbo.GlobalPref WHERE id=6
SELECT @c2serveritymin = val FROM dbo.GlobalPref WHERE id=7
SELECT @c2serveritymax = val FROM dbo.GlobalPref WHERE id=8
SELECT @c3serveritymin = val FROM dbo.GlobalPref WHERE id=9
SELECT @c3serveritymax = val FROM dbo.GlobalPref WHERE id=10
SELECT @c4serveritymin = val FROM dbo.GlobalPref WHERE id=11
SELECT @c4serveritymax = val FROM dbo.GlobalPref WHERE id=12

BEGIN TRANSACTION

SET @rc = 0

IF (@mgserverRepopulationNeeded = 0 AND (@retrievalmode_p = 0 OR @retrievalmode_p = 3 OR @fullretrievalrequired = 1))
	
BEGIN
	IF (@eventfilter = 0)
	BEGIN
		IF @IsQDBNewVer = 1
		BEGIN
		SELECT DISTINCT @datasourcename,
			e.EventID, 
			e.ParentEventID,
			e.JobID,
			e.MachineObjID,
			e.MachineName,
			e.Status,
			e.LastOccurTime,
			e.ObjID,
			e.KPName,
			e.Severity,
			CASE	WHEN @c1serveritymin <= e.Severity AND e.Severity <= @c1serveritymax THEN 1
				WHEN @c2serveritymin <= e.Severity AND e.Severity <= @c2serveritymax THEN 2
				WHEN @c3serveritymin <= e.Severity AND e.Severity <= @c3serveritymax THEN 3
				WHEN @c4serveritymin <= e.Severity AND e.Severity <= @c4serveritymax THEN 4 
				ELSE 1 
			END AS Severity2,
			e.EventMsg,
			e.Occurrence,
			e.ModificationTime,
			NULL as SyncTime,
			e.ChildComment,
			e.RootSrvObjID,
			0,
			e.ElementID,
			e.DepJobID
			FROM dbo.CC_MGServer s, dbo.Event e
			WHERE s.LocalMGID = @localmgid
			AND s.SrvObjID = e.RootSrvObjID
			AND e.Status & 0x80000000 = 0
			
		END
		ELSE
		BEGIN
		SELECT DISTINCT @datasourcename,
			e.EventID, 
			e.ParentEventID,
			e.JobID,
			e.MachineObjID,
			e.MachineName,
			e.Status,
			e.LastOccurTime,
			e.ObjID,
			e.KPName,
			e.Severity,
			CASE	WHEN @c1serveritymin <= e.Severity AND e.Severity <= @c1serveritymax THEN 1
				WHEN @c2serveritymin <= e.Severity AND e.Severity <= @c2serveritymax THEN 2
				WHEN @c3serveritymin <= e.Severity AND e.Severity <= @c3serveritymax THEN 3
				WHEN @c4serveritymin <= e.Severity AND e.Severity <= @c4serveritymax THEN 4 
				ELSE 1 
			END AS Severity2,
			e.EventMsg,
			e.Occurrence,
			e.ModificationTime,
			NULL as SyncTime,
			e.ChildComment,
			e.RootSrvObjID,
			0,
			NULL as ElementID,
			NULL as DepJobID
			FROM dbo.CC_MGServer s, dbo.Event e
			WHERE s.LocalMGID = @localmgid
			AND s.SrvObjID = e.RootSrvObjID
			AND e.Status & 0x80000000 = 0
			
		END
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('CC_SyncEvents: Fail to SELECT events from CC_MGServer for cache manager %d',
				18,-1, @cachemanagerid)
			SET @rc = -1
			GOTO ERROROUT
		END
	
		IF (@ASSERT = 1)
		BEGIN
			SET ROWCOUNT 100
			SET @mytime = getdate()
			INSERT INTO dbo.CC_FetchTrace (InsertTime, ModificationTime, EventID, JobID, Status)
				SELECT  @mytime, e.ModificationTime,e.EventID, 
					e.JobID,
					e.Status
					FROM dbo.CC_MGServer s, dbo.Event e
					WHERE s.LocalMGID = @localmgid
					AND s.SrvObjID = e.RootSrvObjID
					AND e.Status & 0x80000000 = 0
					
			IF (@@ERROR <> 0)
			BEGIN
				RAISERROR('CC_SyncEvents: Fail to INSERT INTO dbo.CC_FetchTrace (1) for cache manager %d, @localmgid %d.',
					10,-1, @cachemanagerid,@localmgid)
				SET @rc = -1
				GOTO ERROROUT
			END
			SET ROWCOUNT 0
		END
	END
	ELSE IF (@eventfilter = 1)
	BEGIN
		
		SET @rc = 0
	END
	ELSE	
	BEGIN
		IF @IsQDBNewVer = 1
		BEGIN
		SELECT DISTINCT @datasourcename,
			e.EventID, 
			e.ParentEventID,
			e.JobID,
			e.MachineObjID,
			e.MachineName,
			e.Status,
			e.LastOccurTime,
			e.ObjID,
			e.KPName,
			e.Severity,
			CASE	WHEN @c1serveritymin <= e.Severity AND e.Severity <= @c1serveritymax THEN 1
				WHEN @c2serveritymin <= e.Severity AND e.Severity <= @c2serveritymax THEN 2
				WHEN @c3serveritymin <= e.Severity AND e.Severity <= @c3serveritymax THEN 3
				WHEN @c4serveritymin <= e.Severity AND e.Severity <= @c4serveritymax THEN 4 
				ELSE 1 
			END AS Severity2,
			e.EventMsg,
			e.Occurrence,
			e.ModificationTime,
			NULL as SyncTime,
			e.ChildComment,
			e.RootSrvObjID,
			0,
			e.ElementID,
			e.DepJobID
			FROM dbo.CC_MGServer s, dbo.Event e
			WHERE s.LocalMGID = @localmgid
			AND s.SrvObjID = e.RootSrvObjID
			AND e.Status & 0x800000FF in (0, 1) 
			
		END
		ELSE
		BEGIN
		SELECT DISTINCT @datasourcename,
			e.EventID, 
			e.ParentEventID,
			e.JobID,
			e.MachineObjID,
			e.MachineName,
			e.Status,
			e.LastOccurTime,
			e.ObjID,
			e.KPName,
			e.Severity,
			CASE	WHEN @c1serveritymin <= e.Severity AND e.Severity <= @c1serveritymax THEN 1
				WHEN @c2serveritymin <= e.Severity AND e.Severity <= @c2serveritymax THEN 2
				WHEN @c3serveritymin <= e.Severity AND e.Severity <= @c3serveritymax THEN 3
				WHEN @c4serveritymin <= e.Severity AND e.Severity <= @c4serveritymax THEN 4 
				ELSE 1 
			END AS Severity2,
			e.EventMsg,
			e.Occurrence,
			e.ModificationTime,
			NULL as SyncTime,
			e.ChildComment,
			e.RootSrvObjID,
			0,
			NULL as ElementID,
			NULL as DepJobID
			FROM dbo.CC_MGServer s, dbo.Event e
			WHERE s.LocalMGID = @localmgid
			AND s.SrvObjID = e.RootSrvObjID
			AND e.Status & 0x800000FF in (0, 1) 
			
		END
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('CC_SyncEvents: Fail to SELECT events from CC_MGServer for cache manager %d',
				18,-1, @cachemanagerid)
			SET @rc = -1
			GOTO ERROROUT
		END
	
		IF (@ASSERT = 1)
		BEGIN
			SET ROWCOUNT 100
			SET @mytime = getdate()
			INSERT INTO dbo.CC_FetchTrace (InsertTime, ModificationTime, EventID, JobID, Status)
				SELECT  @mytime, e.ModificationTime,e.EventID, 
					e.JobID,
					e.Status
					FROM dbo.CC_MGServer s, dbo.Event e
					WHERE s.LocalMGID = @localmgid
					AND s.SrvObjID = e.RootSrvObjID
					AND e.Status & 0x800000FF in (0, 1) 
					
			IF (@@ERROR <> 0)
			BEGIN
				RAISERROR('CC_SyncEvents: Fail to INSERT INTO dbo.CC_FetchTrace (1) for cache manager %d, @localmgid %d.',
					10,-1, @cachemanagerid,@localmgid)
				SET @rc = -1
				GOTO ERROROUT
			END
			SET ROWCOUNT 0
		END
	END

	SET @rc = 0
	UPDATE dbo.CC_CMMGLastRetrievalTime_Event
	 	SET	FullRetrievalRequired_Event = 0,
			LastRetrievalTime_Event = @mt,
			MyLastVSGModRefreshTime_Event = @mt
		WHERE CacheManagerID = @cachemanagerid
		AND LocalMGID = @localmgid
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_SyncEvents: Fail to UPDATE LastRetrievalTime_Event.FullRetrievalRequired_Event for CMID %d, @localmgid %d',
			18,-1, @cachemanagerid, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END
END

ELSE
BEGIN
	
	
	
	
	
	
	IF (@ASSERT = 1 
		AND (		((@modificationtime <        (@mylastvsgmodrefreshtime - @fudgetime))
			AND 	 (@additiontime_server < (@mylastvsgmodrefreshtime - @fudgetime)))
			OR @fullretrievalrequired = 1))
	BEGIN
		RAISERROR('CC_SyncEvents: @modificationtime (%d) must > @mylastvsgmodrefreshtime (%d-%d) (continued in the next message)',
			18,-1, @modificationtime, @mylastvsgmodrefreshtime, @fudgetime)
		RAISERROR('CC_SyncEvents: OR @additiontime_server (%d) must > @mylastvsgmodrefreshtime (%d-%d) and @fullretrievalrequired (%d) should not be 1',
			18,-1, @additiontime_server, @mylastvsgmodrefreshtime, @fudgetime, @fullretrievalrequired)
		SET @rc = -1
		GOTO ERROROUT
	END

	IF @IsQDBNewVer = 1
	BEGIN
	SELECT DISTINCT @datasourcename,
		e.EventID, 
		e.ParentEventID,
		e.JobID,
		e.MachineObjID,
		e.MachineName,
		e.Status,
		e.LastOccurTime,
		e.ObjID,
		e.KPName,
		e.Severity,
		CASE	WHEN @c1serveritymin <= e.Severity AND e.Severity <= @c1serveritymax THEN 1
			WHEN @c2serveritymin <= e.Severity AND e.Severity <= @c2serveritymax THEN 2
			WHEN @c3serveritymin <= e.Severity AND e.Severity <= @c3serveritymax THEN 3
			WHEN @c4serveritymin <= e.Severity AND e.Severity <= @c4serveritymax THEN 4 
			ELSE 1 
		END AS Severity2,
		e.EventMsg,
		e.Occurrence,
		e.ModificationTime,
		NULL as SyncTime,
		e.ChildComment,
		e.RootSrvObjID,
		0,
		e.ElementID,
		e.DepJobID
		FROM dbo.CC_MGServer s, dbo.Event e
		WHERE s.LocalMGID = @localmgid
		AND s.SrvObjID = e.RootSrvObjID
		
		
		AND (e.ModificationTime >= (@mylastvsgmodrefreshtime - @fudgetime)
		     OR s.ModificationTime > (@mylastvsgmodrefreshtime - @fudgetime) 
		    )
	END
	ELSE
	BEGIN
	SELECT DISTINCT @datasourcename,
		e.EventID, 
		e.ParentEventID,
		e.JobID,
		e.MachineObjID,
		e.MachineName,
		e.Status,
		e.LastOccurTime,
		e.ObjID,
		e.KPName,
		e.Severity,
		CASE	WHEN @c1serveritymin <= e.Severity AND e.Severity <= @c1serveritymax THEN 1
			WHEN @c2serveritymin <= e.Severity AND e.Severity <= @c2serveritymax THEN 2
			WHEN @c3serveritymin <= e.Severity AND e.Severity <= @c3serveritymax THEN 3
			WHEN @c4serveritymin <= e.Severity AND e.Severity <= @c4serveritymax THEN 4 
			ELSE 1 
		END AS Severity2,
		e.EventMsg,
		e.Occurrence,
		e.ModificationTime,
		NULL as SyncTime,
		e.ChildComment,
		e.RootSrvObjID,
		0,
		NULL as ElementID,
		NULL as DepJobID
		FROM dbo.CC_MGServer s, dbo.Event e
		WHERE s.LocalMGID = @localmgid
		AND s.SrvObjID = e.RootSrvObjID
		
		
		AND (e.ModificationTime >= (@mylastvsgmodrefreshtime - @fudgetime)
		     OR s.ModificationTime > (@mylastvsgmodrefreshtime - @fudgetime) 
		    )
	END
		
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_SyncEvents: Fail to SELECT servers from CC_MGServer for cache manager %d',
			18,-1, @cachemanagerid)
		SET @rc = -1
		GOTO ERROROUT
	END

	IF (@ASSERT = 1)
	BEGIN
		SET ROWCOUNT 100
		SET @mytime = getdate()
		INSERT INTO dbo.CC_FetchTrace (InsertTime, ModificationTime, EventID, JobID, Status)
			SELECT  @mytime, e.ModificationTime,e.EventID, 
				e.JobID,
				e.Status
			FROM dbo.CC_MGServer s, dbo.Event e
			WHERE s.LocalMGID = @localmgid
			AND s.SrvObjID = e.RootSrvObjID
			
			
			AND (e.ModificationTime >= (@mylastvsgmodrefreshtime - @fudgetime)
			     OR s.ModificationTime > (@mylastvsgmodrefreshtime - @fudgetime) 
			    )
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('CC_SyncEvents: Fail to INSERT INTO dbo.CC_FetchTrace (2) for cache manager %d, @localmgid %d.',
				10,-1, @cachemanagerid,@localmgid)
			SET @rc = -1
			GOTO ERROROUT
		END
		SET ROWCOUNT 0
	END

	SET @rc = 0
	UPDATE dbo.CC_CMMGLastRetrievalTime_Event
		SET	LastRetrievalTime_Event = @mt,
			MyLastVSGModRefreshTime_Event = @lastvsgmodrefreshtime
		WHERE CacheManagerID = @cachemanagerid
		AND LocalMGID = @localmgid
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_SyncEvents: Fail to update last retrieval time for cache manager %d @localmgid %d.',
			18,-1, @cachemanagerid, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END
END

SET @rc = 0

GOTO OKOUT


ERROROUT:
ROLLBACK TRANSACTION
exec master..nqp_sp_error @pidx
RETURN @rc

OKOUT:


COMMIT TRANSACTION
exec master..nqp_sp_done @pidx, @stime
RETURN @rc 


GO


