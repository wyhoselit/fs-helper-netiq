IF OBJECT_ID ( 'dbo.CC_SyncJobs', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_SyncJobs]
GO




CREATE PROCEDURE [dbo].[CC_SyncJobs] @mgguid uniqueidentifier, @retrievalmode_p int = 1
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_SyncJobs: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @mt int, @stime int, @pidx int
EXEC master..nq_time @mt output
exec master..nqp_sp_try 'CC_SyncJobs', @pidx output, @stime output

DECLARE @rc int
DECLARE @cachemanagerid int
DECLARE @lastretrievaltime int
DECLARE @modificationtime int
DECLARE @fullretrievalrequired int
DECLARE @localmgid int
DECLARE @mgserverRepopulationNeeded int
DECLARE @retrievalmode int
DECLARE @mytime datetime
DECLARE @fudgetime int
SET @fudgetime = 5
DECLARE @mylastvsgmodrefreshtime int
DECLARE @lastvsgmodrefreshtime int
DECLARE @ASSERT int
SET @ASSERT = 1
DECLARE @repver nvarchar(256)
DECLARE @ccpatchver nvarchar(256)
Declare @IsQDBNewVer int

SELECT @lastvsgmodrefreshtime = VSGModTimeLastRefreshTime_Job
	FROM dbo.CC_RefreshTime (NOLOCK)
IF (@@ERROR <> 0 OR @@ROWCOUNT <> 1 OR @lastvsgmodrefreshtime < 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncJobs: failed to SELECT VSGModTimeLastRefreshTime_Job, @lastvsgmodrefreshtime(%d).',
		18,-1, @lastvsgmodrefreshtime)
	RETURN -1
END

SET @modificationtime = 0
SET @rc = -1
SET @cachemanagerid = 0
SET @lastretrievaltime = -1
SET @localmgid = -1
SET @mgserverRepopulationNeeded = -1
SET @retrievalmode = 0
DECLARE @mgguidstr varchar(36)


EXEC CC_FetchCCQDBPatchVersion @repver output, @ccpatchver output
SELECT @IsQDBNewVer = 0
IF @repver >= '6.5' AND @ccpatchver >= '6.5'
BEGIN
	SELECT @IsQDBNewVer = 1
END



SELECT @IsQDBNewVer = 1

DECLARE @datasourcename VARCHAR(255)
SELECT @datasourcename = ValueStr FROM dbo.CC_Parameter WHERE ParamName = 'DataSourceName'
IF (@datasourcename IS NULL OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncJobs: failed to find @datasourcename.',
		18,-1)
	RETURN -1
END


EXEC @rc = dbo.CC_SyncJobsMode @mgguid, @retrievalmode output
IF (@rc <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	SET @mgguidstr = cast(@mgguid AS varchar(36))
	RAISERROR('CC_SyncJobs: failed to find @retrievalmode for MGGUID %s.',
		18,-1, @mgguidstr)
	RETURN -1
END

IF (@lastvsgmodrefreshtime = 0) 
BEGIN
	IF (@mgserverRepopulationNeeded = 1) 
	BEGIN
		RAISERROR('CC_SyncJobs: MG servers are not done population yet please wait for cache manager to try again.',
			18,-1)
		RETURN -1
	END
	IF (@retrievalmode_p <> 0)
	BEGIN
		RAISERROR('CC_SyncJobs: @retrievalmode_p(%d) should be 0 when @lastvsgmodrefreshtime = 0 for @localmgid %d.',
			18,-1, @retrievalmode_p, @localmgid)
		RETURN -1
	END
END

IF (@retrievalmode = 3 AND @retrievalmode_p = 1) 
BEGIN
	
	
	
	exec master..nqp_sp_done @pidx, @stime
	SET @mgguidstr = cast(@mgguid AS varchar(36))
	RAISERROR('CC_SyncJobs: Mode has changed to CompleteRetrieval since last time cache manager called CC_SyncJobsMode for MGGUID %s.',
		10,-1, @mgguidstr)
	RETURN 0
END

IF (@ASSERT = 1 AND @retrievalmode = 2 AND @retrievalmode_p = 1)
	
	
BEGIN
	
	
	exec master..nqp_sp_done @pidx, @stime
	SET @mgguidstr = cast(@mgguid AS varchar(36))
	RAISERROR('CC_SyncJobs: an MG server repopulation is requested since last time cache manager called CC_SyncJobsMode for MGGUID %s.',
		10,-1, @mgguidstr)
	RETURN 0
END


DECLARE @jobfilter int
SELECT @localmgid = LocalMGID, @jobfilter = JobFilterType
	FROM dbo.CC_ManagementGroup WHERE MGGUID = @mgguid
IF (@localmgid < 1 OR @@ERROR <> 0 OR @jobfilter < 0 or @jobfilter > 2)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncJobs: failed to find @localmgid(%d), @jobfilter (%d)  for MGGUID %s.',
		18,-1, @localmgid, @jobfilter, @mgguidstr)
	RETURN -1
END

SELECT @mgserverRepopulationNeeded = MGServerRepopulationNeeded 
	FROM dbo.CC_ManagementGroup 
	WHERE LocalMGID = @localmgid
IF (@mgserverRepopulationNeeded < 0 OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncJobs: failed to get @mgserverRepopulationNeeded for @localmgid %d.',
		18,-1, @localmgid)
	RETURN -1
END


SELECT @lastretrievaltime = LastRetrievalTime_Job,
	@fullretrievalrequired = FullRetrievalRequired_Job,
	@mylastvsgmodrefreshtime = MyLastVSGModRefreshTime_Job
	FROM dbo.CC_CMMGLastRetrievalTime_Job (NOLOCK)
	WHERE CacheManagerID = @cachemanagerid
	AND LocalMGID = @localmgid
IF (@@ERROR <> 0 OR @lastretrievaltime < 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncJobs: Failed to fetch last retrieval time for cache manager %d',
		18,-1, @cachemanagerid)
	RETURN -1
END

SELECT @modificationtime = MAX(ModificationTime_Job)
	FROM dbo.CC_ViewCCSG_Modtime mt, dbo.CC_MGMember mb
	WHERE mb.LocalMGID = @localmgid
	AND mb.VSGID = mt.VSGID
	AND mb.Type  = mt.Type
IF (@@ERROR <> 0 OR @modificationtime < 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncJobs: Failed to fetch @modificationtime for cache manager %d',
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
	RAISERROR('CC_SyncJobs: Failed to fetch @modificationtime_server for cache manager %d, @localmgid %d, @additiontime_server %d.',
		18,-1, @cachemanagerid, @localmgid, @additiontime_server)
	RETURN -1
END

BEGIN TRANSACTION

SET @rc = 0

IF (@mgserverRepopulationNeeded = 0 AND (@retrievalmode_p = 0 OR @retrievalmode_p = 3 OR @fullretrievalrequired = 1))
	
BEGIN
	IF (@jobfilter = 0)
	BEGIN
		IF @IsQDBNewVer = 1
		BEGIN
	        SELECT DISTINCT @datasourcename,
		        j.JobID,
		        j.ReservedVarchar1 as EnterpriseJobID,
		        j.ParentJobID,
		        j.KSName,
		        j.VirtualJobID,
		        j.VersID,
		        j.LangID,
		        j.Status,
		        o.Name as ComputerName,
		        j.DropKPObjID,
		        SUSER_SNAME(j.SubmitUserID),	
			j.DisplayAs,	
		        j.SubmitTime,
		        j.PauseTime,
		        j.LastRunTime,
		        j.ModificationTime,
		        NULL as SyncTime,
			MasterJobID,
			NodeID,
			    dbo.fnGetObjNameFromID(NodeID)
		        FROM dbo.CC_MGServer s,  dbo.Job j, dbo.JobObject jo,
			        dbo.Object o
		        WHERE s.LocalMGID = @localmgid
		        AND j.MachineObjID = o.ObjID
		        AND j.JobID = jo.JobID
		        AND s.SrvObjID = jo.RootSrvObjID
		        AND j.Status & 0x08000000 = 0
		        AND j.ParentJobID IS NOT NULL
		END
		ELSE
		BEGIN
	        SELECT DISTINCT @datasourcename,
		        j.JobID,
		        j.ReservedVarchar1 as EnterpriseJobID,
		        j.ParentJobID,
		        j.KSName,
		        j.VirtualJobID,
		        j.VersID,
		        j.LangID,
		        j.Status,
		        o.Name as ComputerName,
		        j.DropKPObjID,
		        SUSER_SNAME(j.SubmitUserID),	
			j.DisplayAs,	
		        j.SubmitTime,
		        j.PauseTime,
		        j.LastRunTime,
		        j.ModificationTime,
		        NULL as SyncTime,
			NULL as MasterJobID,
			NULL as NodeID,
			NULL as NodeName
		        FROM dbo.CC_MGServer s,  dbo.Job j, dbo.JobObject jo,
			        dbo.Object o
		        WHERE s.LocalMGID = @localmgid
		        AND j.MachineObjID = o.ObjID
		        AND j.JobID = jo.JobID
		        AND s.SrvObjID = jo.RootSrvObjID
		        AND j.Status & 0x08000000 = 0
		        AND j.ParentJobID IS NOT NULL
		END
	        IF (@@ERROR <> 0)
	        BEGIN
		        RAISERROR('CC_SyncJobs: Fail to SELECT jobs from CC_MGServer etc for cache manager %d',
			        18,-1, @cachemanagerid)
		        SET @rc = -1
		        GOTO ERROROUT
	        END
        
	        IF (@ASSERT = 1)
	        BEGIN
		        SET ROWCOUNT 100
			SET @mytime = getdate()
		        INSERT INTO dbo.CC_FetchTrace (InsertTime, ModificationTime, JobID, Name, Status)
			        SELECT DISTINCT @mytime, j.ModificationTime, j.JobID,
				        SUBSTRING(j.KSName, 1, 256),
				        j.Status
			        FROM dbo.CC_MGServer s,  dbo.Job j, dbo.JobObject jo,
				        dbo.Object o
			        WHERE s.LocalMGID = @localmgid
			        AND j.MachineObjID = o.ObjID
			        AND j.JobID = jo.JobID
			        AND s.SrvObjID = jo.RootSrvObjID
			        AND j.Status & 0x08000000 = 0
			        AND j.ParentJobID IS NOT NULL
		        IF (@@ERROR <> 0)
		        BEGIN
			        RAISERROR('CC_SyncJobs: Fail to INSERT INTO dbo.CC_FetchTrace (1) for cache manager %d, @localmgid %d.',
				        10,-1, @cachemanagerid,@localmgid)
			        SET @rc = -1
			        GOTO ERROROUT
		        END
		        SET ROWCOUNT 0
		END
	END
	ELSE IF (@jobfilter = 1)
	BEGIN
		
		SET @rc = 0
	END
	ELSE	
	BEGIN
		IF @IsQDBNewVer = 1
		BEGIN
	        SELECT DISTINCT @datasourcename,
		        j.JobID,
		        j.ReservedVarchar1 as EnterpriseJobID,
		        j.ParentJobID,
		        j.KSName,
		        j.VirtualJobID,
		        j.VersID,
		        j.LangID,
		        j.Status,
		        o.Name as ComputerName,
		        j.DropKPObjID,
		        SUSER_SNAME(j.SubmitUserID),	
			j.DisplayAs,	
		        j.SubmitTime,
		        j.PauseTime,
		        j.LastRunTime,
		        j.ModificationTime,
		        NULL as SyncTime,
			MasterJobID,
			NodeID,
		    dbo.fnGetObjNameFromID(NodeID)
		        FROM dbo.CC_MGServer s,  dbo.Job j, dbo.JobObject jo,
			        dbo.Object o
		        WHERE s.LocalMGID = @localmgid
		        AND j.MachineObjID = o.ObjID
		        AND j.JobID = jo.JobID
		        AND s.SrvObjID = jo.RootSrvObjID
		        AND j.Status & 0x080000FF NOT IN (0x08000010, 0x00000010)
		        AND j.ParentJobID IS NOT NULL
		END
		ELSE
		BEGIN
	        SELECT DISTINCT @datasourcename,
		        j.JobID,
		        j.ReservedVarchar1 as EnterpriseJobID,
		        j.ParentJobID,
		        j.KSName,
		        j.VirtualJobID,
		        j.VersID,
		        j.LangID,
		        j.Status,
		        o.Name as ComputerName,
		        j.DropKPObjID,
		        SUSER_SNAME(j.SubmitUserID),	
			j.DisplayAs,	
		        j.SubmitTime,
		        j.PauseTime,
		        j.LastRunTime,
		        j.ModificationTime,
		        NULL as SyncTime,
			NULL as MasterJobID,
			NULL as NodeID,
			NULL as NodeName
		        FROM dbo.CC_MGServer s,  dbo.Job j, dbo.JobObject jo,
			        dbo.Object o
		        WHERE s.LocalMGID = @localmgid
		        AND j.MachineObjID = o.ObjID
		        AND j.JobID = jo.JobID
		        AND s.SrvObjID = jo.RootSrvObjID
		        AND j.Status & 0x080000FF NOT IN (0x08000010, 0x00000010)
		        AND j.ParentJobID IS NOT NULL
		END
	        IF (@@ERROR <> 0)
	        BEGIN
		        RAISERROR('CC_SyncJobs: Fail to SELECT jobs from CC_MGServer etc for cache manager %d',
			        18,-1, @cachemanagerid)
		        SET @rc = -1
		        GOTO ERROROUT
	        END
        
	        IF (@ASSERT = 1)
	        BEGIN
		        SET ROWCOUNT 100
			SET @mytime = getdate()
		        INSERT INTO dbo.CC_FetchTrace (InsertTime, ModificationTime, JobID, Name, Status)
			        SELECT DISTINCT @mytime, j.ModificationTime, j.JobID,
				        SUBSTRING(j.KSName,1,256),
				        j.Status
			        FROM dbo.CC_MGServer s,  dbo.Job j, dbo.JobObject jo,
				        dbo.Object o
			        WHERE s.LocalMGID = @localmgid
			        AND j.MachineObjID = o.ObjID
			        AND j.JobID = jo.JobID
			        AND s.SrvObjID = jo.RootSrvObjID
			        AND j.Status & 0x080000FF NOT IN (0x08000010, 0x00000010)
			        AND j.ParentJobID IS NOT NULL
		        IF (@@ERROR <> 0)
		        BEGIN
			        RAISERROR('CC_SyncJobs: Fail to INSERT INTO dbo.CC_FetchTrace (1) for cache manager %d, @localmgid %d.',
				        10,-1, @cachemanagerid,@localmgid)
			        SET @rc = -1
			        GOTO ERROROUT
		        END
		        SET ROWCOUNT 0
		END
	END


	SET @rc = 0
	UPDATE dbo.CC_CMMGLastRetrievalTime_Job
	 	SET	FullRetrievalRequired_Job   = 0,
			LastRetrievalTime_Job       = @mt,
			MyLastVSGModRefreshTime_Job = @mt
		WHERE CacheManagerID = @cachemanagerid
		AND LocalMGID = @localmgid
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_SyncJobs: Fail to UPDATE FullRetrievalRequired_Job for CMID %d, @localmgid %d',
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
		RAISERROR('CC_SyncJobs: @modificationtime (%d) must > @mylastvsgmodrefreshtime (%d-%d) (continued in the next message)',
			18,-1, @modificationtime, @mylastvsgmodrefreshtime, @fudgetime)
		RAISERROR('CC_SyncJobs: OR @additiontime_server (%d) must > @mylastvsgmodrefreshtime (%d-%d) and @fullretrievalrequired (%d) should not be 1',
			18,-1, @additiontime_server, @mylastvsgmodrefreshtime, @fudgetime, @fullretrievalrequired)
		SET @rc = -1
		GOTO ERROROUT
	END


	
	IF @IsQDBNewVer = 1
	BEGIN
	SELECT DISTINCT @datasourcename, 
			
		j.JobID,
		j.ReservedVarchar1 as EnterpriseJobID,
		j.ParentJobID,
		j.KSName,
		j.VirtualJobID,
		j.VersID,
		j.LangID,
		j.Status,
		o.Name as ComputerName,
		j.DropKPObjID,
		SUSER_SNAME(j.SubmitUserID),	
		j.DisplayAs,	
		j.SubmitTime,
		j.PauseTime,
		j.LastRunTime,
		j.ModificationTime,
		NULL as SyncTime,
		MasterJobID,
		NodeID,
		dbo.fnGetObjNameFromID(NodeID)
		FROM dbo.CC_MGServer s, dbo.Job j, dbo.JobObject jo,
			dbo.Object o
		WHERE s.LocalMGID = @localmgid
		AND   s.SrvObjID = jo.RootSrvObjID
		AND   jo.JobID = j.JobID
		AND   j.MachineObjID = o.ObjID
		AND   (  j.ModificationTime > (@mylastvsgmodrefreshtime-@fudgetime) 
		      OR s.ModificationTime > (@mylastvsgmodrefreshtime-@fudgetime))
		AND   o.Status   & 0x08000000 = 0
	END
	ELSE
	BEGIN
	SELECT DISTINCT @datasourcename, 
			
		j.JobID,
		j.ReservedVarchar1 as EnterpriseJobID,
		j.ParentJobID,
		j.KSName,
		j.VirtualJobID,
		j.VersID,
		j.LangID,
		j.Status,
		o.Name as ComputerName,
		j.DropKPObjID,
		SUSER_SNAME(j.SubmitUserID),	
		j.DisplayAs,	
		j.SubmitTime,
		j.PauseTime,
		j.LastRunTime,
		j.ModificationTime,
		NULL as SyncTime,
		NULL as MasterJobID,
		NULL as NodeID,
		NULL as NodeName
		FROM dbo.CC_MGServer s, dbo.Job j, dbo.JobObject jo,
			dbo.Object o
		WHERE s.LocalMGID = @localmgid
		AND   s.SrvObjID = jo.RootSrvObjID
		AND   jo.JobID = j.JobID
		AND   j.MachineObjID = o.ObjID
		AND   (  j.ModificationTime > (@mylastvsgmodrefreshtime-@fudgetime) 
		      OR s.ModificationTime > (@mylastvsgmodrefreshtime-@fudgetime))
		AND   o.Status   & 0x08000000 = 0
	END
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_SyncJobs: Fail to SELECT jobs from Job for cache manager %d',
			18,-1, @cachemanagerid)
		SET @rc = -1
		GOTO ERROROUT
	END

	IF (@ASSERT = 1)
	BEGIN
		SET ROWCOUNT 100
		SET @mytime = getdate()
		INSERT INTO dbo.CC_FetchTrace (InsertTime, ModificationTime, JobID, Name, Status)
			SELECT DISTINCT @mytime, j.ModificationTime, j.JobID,
				SUBSTRING(j.KSName,1,256),
				j.Status
				FROM dbo.CC_MGServer s, dbo.Job j, dbo.JobObject jo,
					dbo.Object o
				WHERE s.LocalMGID = @localmgid
				AND   s.SrvObjID = jo.RootSrvObjID
				AND   jo.JobID = j.JobID
				AND   j.MachineObjID = o.ObjID
				AND   (  j.ModificationTime > (@mylastvsgmodrefreshtime-@fudgetime) 
				      OR s.ModificationTime > (@mylastvsgmodrefreshtime-@fudgetime))
				AND   o.Status   & 0x08000000 = 0
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('CC_SyncJobs: Fail to INSERT INTO dbo.CC_FetchTrace (2) for cache manager %d, @localmgid %d.',
				10,-1, @cachemanagerid,@localmgid)
			SET @rc = -1
			GOTO ERROROUT
		END
		SET ROWCOUNT 0
	END

	UPDATE dbo.CC_CMMGLastRetrievalTime_Job
		SET	LastRetrievalTime_Job       = @mt,
			MyLastVSGModRefreshTime_Job = @lastvsgmodrefreshtime
		WHERE CacheManagerID = @cachemanagerid
		AND LocalMGID = @localmgid
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_SyncJobs: Fail to update last retrieval time for cache manager %d @localmgid %d.',
			18,-1, @cachemanagerid, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END
END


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


