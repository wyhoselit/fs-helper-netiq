IF OBJECT_ID ( 'dbo.CC_SyncServers', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_SyncServers]
GO




CREATE PROCEDURE [dbo].[CC_SyncServers] @mgguid uniqueidentifier, @retrievalmode_p int = 1
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_SyncServers: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @mt int, @stime int, @pidx int
EXEC master..nq_time @mt output
exec master..nqp_sp_try 'CC_SyncServers', @pidx output, @stime output

DECLARE @rc int
DECLARE @cachemanagerid int
DECLARE @lastretrievaltime int
DECLARE @fullretrievalrequired int
DECLARE @localmgid int
DECLARE @mgserverRepopulationNeeded int
DECLARE @retrievalmode int
DECLARE @ASSERT int
DECLARE @fudgetime int
SET @fudgetime = 5
DECLARE @mylastvsgmodrefreshtime int
DECLARE @mytime datetime


DECLARE @lastvsgmodrefreshtime int
SELECT @lastvsgmodrefreshtime = VSGModTimeLastRefreshTime_Server
	FROM dbo.CC_RefreshTime (NOLOCK)
IF (@@ERROR <> 0 OR @@ROWCOUNT <> 1 OR @lastvsgmodrefreshtime < 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncServers: failed to SELECT VSGModTimeLastRefreshTime_Server @lastvsgmodrefreshtime %d.',
		18,-1, @lastvsgmodrefreshtime)
	RETURN -1
END

SET @rc = -1
SET @cachemanagerid = 0
SET @lastretrievaltime = -1
SET @localmgid = -1
SET @mgserverRepopulationNeeded = -1
SET @retrievalmode = 0
SET @ASSERT = 1 
DECLARE @mgguidstr varchar(36)

SELECT @localmgid = LocalMGID FROM dbo.CC_ManagementGroup WHERE MGGUID = @mgguid
IF (@localmgid < 1 OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	SET @mgguidstr = cast(@mgguid AS varchar(36))
	RAISERROR('CC_SyncServers: failed to find @localmgid for MGGUID %s.',
		18,-1, @mgguidstr)
	RETURN -1
END


SELECT @lastretrievaltime = LastRetrievalTime_Server,
	@fullretrievalrequired = FullRetrievalRequired_Server,
	@mylastvsgmodrefreshtime = MyLastVSGModRefreshTime_Server
	FROM dbo.CC_CMMGLastRetrievalTime_Server (NOLOCK)
	WHERE CacheManagerID = @cachemanagerid
	AND LocalMGID = @localmgid
IF (@@ERROR <> 0 OR @lastretrievaltime < 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncServers: Failed to fetch last retrieval time for cache manager %d @localmgid %d.',
		18,-1, @cachemanagerid, @localmgid)
	RETURN -1
END

IF (@lastvsgmodrefreshtime = 0) 
BEGIN
	IF (@mgserverRepopulationNeeded = 1) 
	BEGIN
		RAISERROR('CC_SyncServers: MG servers are not done population yet please wait for cache manager to try again.',
			18,-1)
		RETURN -1
	END
	IF (@retrievalmode_p <> 0)
	BEGIN
		RAISERROR('CC_SyncServers: @retrievalmode_p(%d) should be 0 when @lastvsgmodrefreshtime = 0 for @localmgid %d.',
			18,-1, @retrievalmode_p, @localmgid)
		RETURN -1
	END
END


EXEC @rc = dbo.CC_SyncServersMode @mgguid, @retrievalmode output
IF (@rc <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	SET @mgguidstr = cast(@mgguid AS varchar(36))
	RAISERROR('CC_SyncServers: failed to find @retrievalmode for MGGUID %s.',
		18,-1, @mgguidstr)
	RETURN -1
END

IF (@retrievalmode = 3 AND @retrievalmode_p = 1) 
BEGIN
	
	
	
	exec master..nqp_sp_done @pidx, @stime
	SET @mgguidstr = cast(@mgguid AS varchar(36))
	RAISERROR('CC_SyncServers: Mode has changed to CompleteRetrieval since last time cache manager called CC_SyncServersMode for MGGUID %s.',
		10,-1, @mgguidstr)
	RETURN 0
END


DECLARE @datasourcename VARCHAR(255)
SELECT @datasourcename = ValueStr FROM dbo.CC_Parameter WHERE ParamName = 'DataSourceName'
IF (@datasourcename IS NULL OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncServers: failed to find @datasourcename.',
		18,-1)
	RETURN -1
END

CREATE TABLE #sm0 (SrvObjID int PRIMARY KEY,
		RootMachineObjID int NOT NULL,
		C1EventCount int NOT NULL,
		C2EventCount int NOT NULL,
		C3EventCount int NOT NULL,
		C4EventCount int NOT NULL,
		JobCount     int NOT NULL
		)
IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncServers: failed to create temp table #sm0.',
		18,-1)
	RETURN -1
END

CREATE TABLE #sm (SrvObjID int PRIMARY KEY,
		RootMachineObjID int NOT NULL,
		C1EventCount int NOT NULL,
		C2EventCount int NOT NULL,
		C3EventCount int NOT NULL,
		C4EventCount int NOT NULL,
		JobCount     int NOT NULL
		)
IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncServers: failed to create temp table #sm.',
		18,-1)
	RETURN -1
END

CREATE TABLE #sm2 (SrvObjID int PRIMARY KEY,
		RootMachineObjID int NOT NULL,
		C1EventCount int NOT NULL,
		C2EventCount int NOT NULL,
		C3EventCount int NOT NULL,
		C4EventCount int NOT NULL,
		JobCount     int NOT NULL
		)
IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncServers: failed to create temp table #sm2.',
		18,-1)
	RETURN -1
END

CREATE TABLE #sm3 (SrvObjID int PRIMARY KEY,
		RootMachineObjID int NOT NULL,
		JobCount     int NOT NULL
		)
IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncServers: failed to create temp table #sm3.',
		18,-1)
	RETURN -1
END

BEGIN TRANSACTION

EXEC master..nq_time @mt output


IF (@retrievalmode_p = 3 OR @retrievalmode_p = 0)
BEGIN
	
	
	INSERT INTO #sm
		SELECT SrvObjID, 0,0,0,0,0,0
			FROM dbo.CC_MGServer
			WHERE LocalMGID = @localmgid
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_SyncServers: Fail to INSERT INTO #sm (1) cache manager %d @localmgid %d.',
			18,-1, @cachemanagerid, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END
END

ELSE 
BEGIN
	IF (@ASSERT = 1 AND @retrievalmode_p <> 1)
	BEGIN
		RAISERROR('CC_SyncServers: @retrievalmode_p (%d) must be 1 cache manager %d',
			18,-1, @retrievalmode_p, @cachemanagerid)
		SET @rc = -1
		GOTO ERROROUT
	END

	
	
	INSERT INTO #sm 
		SELECT s.SrvObjID, 0,0,0,0,0,0
			FROM dbo.CC_MGServer s, dbo.Object o
			WHERE s.LocalMGID = @localmgid
			AND s.RootMachineObjID = o.ObjID	
			
			AND (o.ModificationTime >= (@mylastvsgmodrefreshtime - @fudgetime)
		     	     OR s.ModificationTime       > (@mylastvsgmodrefreshtime - @fudgetime)
		     	     OR s.ModificationTime_Event > (@mylastvsgmodrefreshtime - @fudgetime)
		     	     OR s.ModificationTime_Job   > (@mylastvsgmodrefreshtime - @fudgetime))
			AND o.Status & 0x08000000 = 0
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_SyncServers: Fail to INSERT INTO #sm0 cache manager %d @localmgid %d.',
			18,-1, @cachemanagerid, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END
END


INSERT INTO #sm2 
	SELECT o.RootSrvObjID, o.RootMachineObjID,
		SUM(o.C1EventCount),
		SUM(o.C2EventCount),
		SUM(o.C3EventCount),
		SUM(o.C4EventCount),
		0 
	FROM #sm, dbo.Object o
	WHERE #sm.SrvObjID = o.RootSrvObjID
	AND Status & 0x08000000 = 0
	GROUP BY o.RootSrvObjID, o.RootMachineObjID
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_SyncServers: Fail to INSERT INTO #sm2 cache manager %d @localmgid %d.',
		18,-1, @cachemanagerid, @localmgid)
	SET @rc = -1
	GOTO ERROROUT
END


insert into #sm3
	SELECT jo.RootSrvObjID, j.MachineObjID,	COUNT(DISTINCT jo.JobID)
	FROM #sm, dbo.Job j, dbo.JobObject jo, dbo.Object o
	WHERE #sm.SrvObjID = jo.RootSrvObjID
	AND jo.JobID = j.JobID
	AND jo.RootSrvObjID = o.ObjID
	AND j.MachineObjID = o.RootMachineObjID 
		
		
	AND o.Status & 0x08000000 = 0
	AND j.Status & 0x080000FF = 1
	GROUP BY jo.RootSrvObjID, j.MachineObjID
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_SyncServers: Fail to INSERT INTO #sm3 cache manager %d @localmgid %d.',
		18,-1, @cachemanagerid, @localmgid)
	SET @rc = -1
	GOTO ERROROUT
END

UPDATE #sm2
	SET JobCount = #sm3.JobCount
	FROM #sm2, #sm3
	WHERE #sm2.SrvObjID = #sm3.SrvObjID
	AND #sm2.RootMachineObjID = #sm3.RootMachineObjID
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_SyncServers: Fail to UPDATE #sm2 cache manager %d @localmgid %d.',
		18,-1, @cachemanagerid, @localmgid)
	SET @rc = -1
	GOTO ERROROUT
END



UPDATE dbo.CC_SrvEventJobCount
	SET	C1EventCount = s.C1EventCount,
		C2EventCount = s.C2EventCount,
		C3EventCount = s.C3EventCount,
		C4EventCount = s.C4EventCount,
		JobCount     = s.JobCount
	FROM dbo.CC_SrvEventJobCount c, #sm2 s
	WHERE c.RootMachineObjID = s.RootMachineObjID
	AND c.SrvObjID = s.SrvObjID
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_SyncServers: Fail to UPDATE dbo.CC_SrvEventJobCount cache manager %d @localmgid %d.',
		18,-1, @cachemanagerid, @localmgid)
	SET @rc = -1
	GOTO ERROROUT
END



TRUNCATE TABLE #sm3
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_SyncServers: Fail to Truncate #sm3 cache manager %d @localmgid %d.',
		18,-1, @cachemanagerid, @localmgid)
	SET @rc = -1
	GOTO ERROROUT
END

insert into #sm3
	SELECT j.MachineObjID, j.MachineObjID,	COUNT(DISTINCT jo.JobID)
	FROM dbo.CC_MGServer ms, dbo.Job j, dbo.JobObject jo, dbo.Object o
	WHERE ms.LocalMGID = @localmgid
	AND ms.SrvObjID = jo.RootSrvObjID
	AND jo.JobID = j.JobID
	AND jo.RootSrvObjID = o.ObjID
	AND j.MachineObjID = o.RootMachineObjID 
		
		
	AND o.Status & 0x08000000 = 0
	AND j.Status & 0x080000FF = 1
	GROUP BY j.MachineObjID
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_SyncServers: (2) Fail to INSERT INTO #sm3 cache manager %d @localmgid %d.',
		18,-1, @cachemanagerid, @localmgid)
	SET @rc = -1
	GOTO ERROROUT
END

TRUNCATE TABLE #sm
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_SyncServers: Fail to Truncate #sm cache manager %d @localmgid %d.',
		18,-1, @cachemanagerid, @localmgid)
	SET @rc = -1
	GOTO ERROROUT
END


INSERT INTO #sm
	SELECT	RootMachineObjID, RootMachineObjID, SUM(C1EventCount),
		SUM(C2EventCount), SUM(C3EventCount), SUM(C4EventCount),
		0
	FROM dbo.CC_SrvEventJobCount c
	WHERE EXISTS (SELECT 1 FROM #sm2 s
			WHERE c.RootMachineObjID = s.RootMachineObjID)
	AND   EXISTS (SELECT 1 FROM dbo.CC_MGServer s2
			WHERE s2.LocalMGID = @localmgid
			AND c.SrvObjID = s2.SrvObjID)
	GROUP BY RootMachineObjID
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_SyncServers: Fail to INSERT INTO #sm (1) cache manager %d @localmgid %d.',
		18,-1, @cachemanagerid, @localmgid)
	SET @rc = -1
	GOTO ERROROUT
END


UPDATE #sm
	SET JobCount = #sm3.JobCount
	FROM #sm, #sm3
	WHERE #sm.SrvObjID = #sm3.SrvObjID
	AND #sm.RootMachineObjID = #sm3.RootMachineObjID
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_SyncServers: Fail to UPDATE #sm cache manager %d @localmgid %d.',
		18,-1, @cachemanagerid, @localmgid)
	SET @rc = -1
	GOTO ERROROUT
END


INSERT INTO #sm
	SELECT SrvObjID, RootMachineObjID, C1EventCount, C2EventCount, C3EventCount, C4EventCount, JobCount
	FROM #sm2
	WHERE SrvObjID <> RootMachineObjID
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_SyncServers: Fail to INSERT INTO #sm (2) cache manager %d @localmgid %d.',
		18,-1, @cachemanagerid, @localmgid)
	SET @rc = -1
	GOTO ERROROUT
END

SELECT  @datasourcename AS DataSourceName,
	o.ObjID,
	o.TypeID,
	t.Name as TypeName,
	s.JobCount,
	CASE	WHEN s.C1EventCount >  0 AND s.C2EventCount >  0 AND s.C3EventCount >  0 AND s.C4EventCount >  0 THEN 0x0000000F
		WHEN s.C1EventCount >  0 AND s.C2EventCount >  0 AND s.C3EventCount >  0 AND s.C4EventCount <= 0 THEN 0x00000007
		WHEN s.C1EventCount >  0 AND s.C2EventCount >  0 AND s.C3EventCount <= 0 AND s.C4EventCount >  0 THEN 0x0000000B
		WHEN s.C1EventCount >  0 AND s.C2EventCount >  0 AND s.C3EventCount <= 0 AND s.C4EventCount <= 0 THEN 0x00000003
		WHEN s.C1EventCount >  0 AND s.C2EventCount <= 0 AND s.C3EventCount >  0 AND s.C4EventCount >  0 THEN 0x0000000D
		WHEN s.C1EventCount >  0 AND s.C2EventCount <= 0 AND s.C3EventCount >  0 AND s.C4EventCount <= 0 THEN 0x00000005
		WHEN s.C1EventCount >  0 AND s.C2EventCount <= 0 AND s.C3EventCount <= 0 AND s.C4EventCount >  0 THEN 0x00000009
		WHEN s.C1EventCount >  0 AND s.C2EventCount <= 0 AND s.C3EventCount <= 0 AND s.C4EventCount <= 0 THEN 0x00000001
		WHEN s.C1EventCount <= 0 AND s.C2EventCount >  0 AND s.C3EventCount >  0 AND s.C4EventCount >  0 THEN 0x0000000E
		WHEN s.C1EventCount <= 0 AND s.C2EventCount >  0 AND s.C3EventCount >  0 AND s.C4EventCount <= 0 THEN 0x00000006
		WHEN s.C1EventCount <= 0 AND s.C2EventCount >  0 AND s.C3EventCount <= 0 AND s.C4EventCount >  0 THEN 0x0000000A
		WHEN s.C1EventCount <= 0 AND s.C2EventCount >  0 AND s.C3EventCount <= 0 AND s.C4EventCount <= 0 THEN 0x00000002
		WHEN s.C1EventCount <= 0 AND s.C2EventCount <= 0 AND s.C3EventCount >  0 AND s.C4EventCount >  0 THEN 0x0000000C
		WHEN s.C1EventCount <= 0 AND s.C2EventCount <= 0 AND s.C3EventCount >  0 AND s.C4EventCount <= 0 THEN 0x00000004
		WHEN s.C1EventCount <= 0 AND s.C2EventCount <= 0 AND s.C3EventCount <= 0 AND s.C4EventCount >  0 THEN 0x00000008
		WHEN s.C1EventCount <= 0 AND s.C2EventCount <= 0 AND s.C3EventCount <= 0 AND s.C4EventCount <= 0 THEN 0x00000000
		ELSE 0
	END as EventSeverity,
	j.Name as Computer,
	o.Name as Server,
	o.Status,
	o.Platform,
	o.ModificationTime,
	NULL as SyncTime,
	l.VersID,
	l.LangID,
	o.RootMachineObjID,
	t.Header1,
	t.Header2,
	t.Header3,
	t.Header4,
	t.Header5,
	t.Header6,
	t.Header7,
	t.Header8,
	o.String1,
	o.String2,
	o.String3,
	o.String4,
	o.String5,
	o.String6,
	o.String7,
	o.String8
	FROM #sm s, dbo.Object o LEFT JOIN dbo.MCVersLang l ON o.RootMachineObjID = l.MCMachineObjID,
		dbo.Object j, dbo.ObjectType t 
	WHERE s.SrvObjID = o.ObjID
	AND o.RootMachineObjID = j.ObjID
	AND o.TypeID = t.TypeID
	AND o.Status & 0x08000000 = 0
	AND j.Status & 0x08000000 = 0
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_SyncServers: Fail to SELECT servers from CC_MGServer for cache manager %d',
		18,-1, @cachemanagerid)
	SET @rc = -1
	GOTO ERROROUT
END

IF (@ASSERT = 1)
BEGIN
	SET ROWCOUNT 100
	SET @mytime = getdate()
	INSERT INTO dbo.CC_FetchTrace (InsertTime, ModificationTime, ObjID, Name, Status)
		SELECT  @mytime, o.ModificationTime, o.ObjID,				
			SUBSTRING(o.Name, 1, 40) as Server,
			o.Status
		FROM #sm s, dbo.Object o
		WHERE s.SrvObjID = o.ObjID
		AND o.Status & 0x08000000 = 0
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_SyncServers: Fail to INSERT INTO dbo.CC_FetchTrace for cache manager %d, @localmgid %d.',
			10,-1, @cachemanagerid,@localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END
	SET ROWCOUNT 0
END

SET @rc = 0


IF (@ASSERT = 1 AND @lastvsgmodrefreshtime = 0)
BEGIN
	IF @retrievalmode_p = 0 
	BEGIN
		SET @lastvsgmodrefreshtime = @mt
	END
	ELSE
	BEGIN
		RAISERROR('CC_SyncServers: @lastvsgmodrefreshtime should not be 0.',
			18,-1)
		SET @rc = -1
		GOTO ERROROUT
	END
END


UPDATE dbo.CC_CMMGLastRetrievalTime_Server
	SET LastRetrievalTime_Server = @mt,
		MyLastVSGModRefreshTime_Server = @lastvsgmodrefreshtime
	WHERE CacheManagerID = @cachemanagerid
	AND LocalMGID = @localmgid
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_SyncServers: Fail to update last retrieval time for cache manager %d @localmgid %d.',
		18,-1, @cachemanagerid, @localmgid)
	SET @rc = -1
	GOTO ERROROUT
END

IF (@retrievalmode_p = 3 OR @retrievalmode_p = 0)
BEGIN
	UPDATE dbo.CC_CMMGLastRetrievalTime_Server
		SET	FullRetrievalRequired_Server = 0
		WHERE CacheManagerID = @cachemanagerid
		AND LocalMGID = @localmgid
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_SyncServers: Fail to update FullRetrievalRequired_Server for cache manager %d @localmgid %d.',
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


