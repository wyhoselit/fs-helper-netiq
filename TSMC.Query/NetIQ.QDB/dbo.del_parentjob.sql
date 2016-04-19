IF OBJECT_ID ( 'dbo.del_parentjob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[del_parentjob]
GO


CREATE PROCEDURE [dbo].[del_parentjob]
	@jobid int,
	@batch int
WITH ENCRYPTION
AS




DECLARE @rc int, @status int, @mt int, @now int, @val int, @pur_evt int, @pur_dat int
DECLARE @c1min int, @c1max int, @c2min int, @c2max int, @c3min int, @c3max int, @c4min int, @c4max int
EXEC master..nq_time @mt output
EXEC master..nq_now @now output

DECLARE @nq_debug int,@entitytype int
EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('failed dbo.GetGlobalPref 9999; @rc %d.', 18, -1, @rc)
	RETURN -1
END

EXEC @rc = dbo.GetGlobalPref 28 , @val output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('del_parentjob: error dbo.GetGlobalPref 28; job %d', 18, -1, @jobid) 
	RETURN -1
END

EXEC @rc = dbo.GetGlobalPref 67 , @pur_evt output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	RAISERROR('del_parentjob: error dbo.GetGlobalPref 67; job %d', 18, -1, @jobid) 
	RETURN -1
END

EXEC @rc = dbo.GetGlobalPref 68 , @pur_dat output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	RAISERROR('del_parentjob: error dbo.GetGlobalPref 68; job %d', 18, -1, @jobid) 
	RETURN -1
END

SELECT @entitytype = dbo.MPex_fnGetEntityType(N'Job')

BEGIN TRANSACTION del_parentjob
SAVE TRANSACTION del_parentjob

SELECT @status=Status FROM dbo.Job WHERE JobID=@jobid
IF ((@@ROWCOUNT <> 1) OR (@@ERROR<>0))
BEGIN
	ROLLBACK TRANSACTION del_parentjob
	COMMIT TRANSACTION del_parentjob
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('del_parentjob: invalid parent jobid %d', 18, -1, @jobid) 
	RETURN -1
END


EXEC @rc = dbo.DelActionTmplCascade @jobid,@batch
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION del_parentjob
	COMMIT TRANSACTION del_parentjob
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('del_parentjob: DelActionTmplCascade failed for jobid %d', 18, -1, @jobid) 
	RETURN -1
END


IF (@val = 1)
BEGIN
	INSERT INTO dbo.JobHistory (JobID, KSName, Status, LogTime, Operation, UserID, VersID, BuildID, SourceID, ModificationTime)
		SELECT DISTINCT JobID, KSName, Status, @now, 'Delete', SUSER_SID(), VersID, BuildID, SourceID, @mt
		FROM dbo.Job (NOLOCK) WHERE ParentJobID = @jobid AND Status & 0x08000000 = 0
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION del_parentjob
		COMMIT TRANSACTION del_parentjob
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('del_parentjob: JobHistory insertion failed for parentjobid %d', 18, -1, @jobid) 
		RETURN -1
	END
END


IF (@pur_evt = 1)
BEGIN


	Declare @myerror int
	Declare @tmpjevtcount int
	CREATE TABLE #tmpjevt ( 
		JobID int NOT NULL, 
		EventID int NOT NULL, 
		OldEventStatus int NOT NULL,
		NewEventStatus int NULL,
		ObjID int NOT NULL, 
		Severity int NOT NULL, 
		Occurrence int NOT NULL
	)
	INSERT #tmpjevt (JobID, EventID, OldEventStatus, ObjID, Severity, Occurrence)
		SELECT J.JobID, V.EventID, CASE WHEN V.ParentEventID IS NULL THEN 2 ELSE V.Status END, 
		V.ObjID, V.Severity, V.Occurrence FROM dbo.Job J (NOLOCK), dbo.Event V (NOLOCK) 
		WHERE J.ParentJobID = @jobid AND J.JobID = V.JobID
		AND V.Status&0x80000000=0 
		AND J.Status&0x08000000=0 
	SELECT @myerror = @@ERROR, @tmpjevtcount = @@rowcount
	IF (@myerror<>0)
	BEGIN
		ROLLBACK TRANSACTION del_parentjob
		COMMIT TRANSACTION del_parentjob
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('del_parentjob: population of #tmpjevt failed for parentjobid %d', 18, -1, @jobid) 
		RETURN -1
	END

	IF (@tmpjevtcount)>0
	BEGIN
	 
		UPDATE dbo.Event
			SET ModificationTime = @mt, 
			Status=Status|0x80000000  
			FROM #tmpjevt
			WHERE #tmpjevt.EventID = dbo.Event.EventID
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION del_parentjob
			COMMIT TRANSACTION del_parentjob
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('del_parentjob: failed to delete event with jobid %d', 18, -1, @jobid) 
			RETURN -1
		END





		EXEC @rc = dbo.GetGlobalSeverity @c1min out,@c1max out, @c2min out, @c2max out, @c3min out,@c3max out, @c4min out, @c4max out
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			ROLLBACK TRANSACTION del_parentjob
			COMMIT TRANSACTION del_parentjob
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('del_parentjob: failed to get all severity level preferences, jobid: %d',18,-1, @jobid)
			RETURN -1
		END
		UPDATE dbo.Object
			SET C1EventCount = CASE WHEN C1EventCount - R.C1Event > 0 THEN C1EventCount - R.C1Event ELSE 0 END,
			C2EventCount = CASE WHEN C2EventCount - R.C2Event > 0 THEN C2EventCount - R.C2Event ELSE 0 END,
			C3EventCount = CASE WHEN C3EventCount - R.C3Event > 0 THEN C3EventCount - R.C3Event ELSE 0 END,
			C4EventCount = CASE WHEN C4EventCount - R.C4Event > 0 THEN C4EventCount - R.C4Event ELSE 0 END 
			FROM  (SELECT ObjID, 
			SUM(CASE WHEN Severity BETWEEN @c1min AND @c1max THEN Occurrence ELSE 0 END),	
			SUM(CASE WHEN Severity BETWEEN @c2min AND @c2max THEN Occurrence ELSE 0 END),
			SUM(CASE WHEN Severity BETWEEN @c3min AND @c3max THEN Occurrence ELSE 0 END),
			SUM(CASE WHEN Severity BETWEEN @c4min AND @c4max THEN Occurrence ELSE 0 END)
			FROM #tmpjevt WHERE OldEventStatus & 0xF = 0  
			GROUP by ObjID) AS R(ObjID, C1Event, C2Event, C3Event, C4Event)
			WHERE dbo.Object.ObjID = R.ObjID
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION del_parentjob
			COMMIT TRANSACTION del_parentjob
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('del_parentjob: failed to update EventCount of Object, jobid %d',18,-1, @jobid)
			RETURN -1
		END
	END 
END 

IF (@pur_dat = 1)
BEGIN
	
	CREATE TABLE #tmpjdat(JobID int, DataID int)
	INSERT #tmpjdat (JobID, DataID) SELECT J.JobID, H.DataID
		FROM dbo.Job J (NOLOCK), dbo.DataHeader H (NOLOCK) 
		WHERE (J.ParentJobID = @jobid AND J.JobID = H.JobID) 
		AND J.Status&0x08000000=0
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION del_parentjob
		COMMIT TRANSACTION del_parentjob
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('del_parentjob: failed to insert into #tmpjdat for JobID=%d', 18, -1, @jobid) 
		RETURN -1
	END


	INSERT #tmpjdat(JobID, DataID) SELECT JobID, DataID
		FROM dbo.DataHeader (NOLOCK) WHERE JobID = @jobid
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION del_parentjob
		COMMIT TRANSACTION del_parentjob
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('del_parentjob: failed to insert into #tmpjdat for JobID=%d', 18, -1, @jobid) 
		RETURN -1
	END

	IF (SELECT COUNT(*) FROM #tmpjdat)>0
	BEGIN
		DELETE dbo.DataLogon 
			FROM #tmpjdat
			WHERE #tmpjdat.DataID = dbo.DataLogon.DataID
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION del_parentjob
			COMMIT TRANSACTION del_parentjob
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('del_parentjob: failed to delete DataLogon associated with jobid %d',18,-1, @jobid)
			RETURN -1
		END
		UPDATE dbo.DataHeader 
		Set dbo.DataHeader.Status = dbo.DataHeader.Status | 0x08000000,
		    dbo.DataHeader.StreamID = CASE WHEN dbo.DataHeader.StreamID > 900000000 THEN dbo.DataHeader.StreamID ELSE dbo.DataHeader.StreamID + @mt END
			FROM #tmpjdat
			WHERE #tmpjdat.DataID = dbo.DataHeader.DataID
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION del_parentjob
			COMMIT TRANSACTION del_parentjob
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('del_parentjob: failed to delete DataHeader associated with jobid %d',18,-1, @jobid)
			RETURN -1
		END
		UPDATE dbo.modtime
			SET del=CASE WHEN @mt>del THEN @mt ELSE del END
			WHERE tabid=4 
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION del_parentjob
			COMMIT TRANSACTION del_parentjob
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('del_parentjob: fail to update moditme for mark delete dataheader',18,-1)
			RETURN -1 
		END
		INSERT dbo.DataHeaderDeleted (DataID, JobID, MCMachineObjID, StreamID, StreamName, ModificationTime)
			SELECT A.DataID, A.JobID, A.MCMachineObjID, A.StreamID, A.StreamName, @mt
			FROM dbo.DataHeader A, #tmpjdat B
			WHERE B.DataID = A.DataID
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION del_parentjob
			COMMIT TRANSACTION del_parentjob
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('del_parentjob: fail to insert DataHeaderDeleted.',18,-1)
			RETURN -1 
		END
	END 
END 


EXEC @rc = dbo.MPex_DeleteParamOverrides @jobid,NULL,@entitytype,1
IF (@rc <> 0)
BEGIN
	ROLLBACK TRANSACTION del_parentjob
	COMMIT TRANSACTION del_parentjob
	RAISERROR('del_parentjob: failed to delete overrides parent jobid %d', 18, -1, @jobid)
	RETURN -1
END

UPDATE dbo.Job SET Status=(0x08000000) WHERE ParentJobID=@jobid
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION del_parentjob
	COMMIT TRANSACTION del_parentjob
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('del_parentjob: failed to delete jobs with parent jobid %d', 18, -1, @jobid)
	RETURN -1
END


UPDATE dbo.Job SET Status=(0x08000000) WHERE JobID=@jobid
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION del_parentjob
	COMMIT TRANSACTION del_parentjob
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('del_parentjob: failed to delete parent jobid %d', 18, -1, @jobid)	
	RETURN -1
END
COMMIT TRANSACTION del_parentjob

RETURN 0


GO


