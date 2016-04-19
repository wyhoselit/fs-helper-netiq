IF OBJECT_ID ( 'dbo.del_childjob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[del_childjob]
GO


CREATE PROCEDURE [dbo].[del_childjob]
	@jobid int,
	@batch int
WITH ENCRYPTION
AS





DECLARE @rc int, @parentjobid int, @status int, @mt int, @pur_evt int, @pur_dat int, @val int
DECLARE @c1min int, @c1max int, @c2min int, @c2max int, @c3min int, @c3max int, @c4min int, @c4max int
DECLARE @p_buildid varchar(128), @p_sourceid int, @versid int, @langid int, @ksname varchar(256), @sourceid int, 
		@buildid varchar(20)
DECLARE @myerror int,@entitytype int
DECLARE @tmpjevtcount int
DECLARE @tmpjdatcount int
exec master..nq_time @mt output
DECLARE @stime int, @pidx int

DECLARE @nq_debug int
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
		RAISERROR('failed dbo.GetGlobalPref 28; @rc %d.', 18, -1, @rc)
	RETURN -1
END

EXEC @rc = dbo.GetGlobalPref 67 , @pur_evt output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('failed dbo.GetGlobalPref 67; @rc %d.', 18, -1, @rc)
	RETURN -1
END

EXEC @rc = dbo.GetGlobalPref 68 , @pur_dat output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('failed dbo.GetGlobalPref 68; @rc %d.', 18, -1, @rc)
	RETURN -1
END
exec master..nqp_sp_try 'del_childjob', @pidx output, @stime output

select @entitytype = dbo.MPex_fnGetEntityType(N'Job')

BEGIN TRANSACTION del_childjob
SAVE TRANSACTION del_childjob

SELECT  @parentjobid=ParentJobID,@status=Status, @versid=VersID, @langid=LangID,
	@ksname=KSName, @buildid=BuildID, @sourceid = SourceID
 FROM dbo.Job WHERE JobID=@jobid
IF (@@ROWCOUNT <> 1 OR @@ERROR <> 0)
BEGIN
  IF (@batch=0 OR @nq_debug=1)
    RAISERROR('del_childjob: invalid child job %d', 18, -1, @jobid) 
  ROLLBACK TRANSACTION del_childjob
  COMMIT TRANSACTION del_childjob
  exec master..nqp_sp_error @pidx
  RETURN -1
END


EXEC @rc = MPex_DeleteParamOverrides @jobid,@versid,@entitytype
IF (@rc <> 0)
BEGIN
	RAISERROR('del_childjob: invalid child job %d', 18, -1, @jobid) 
	ROLLBACK TRANSACTION del_childjob
	COMMIT TRANSACTION del_childjob
	exec master..nqp_sp_error @pidx
	RETURN -1
END

IF (@pur_evt = 1)
BEGIN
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
	 SELECT JobID, EventID, CASE WHEN ParentEventID IS NULL THEN 2 ELSE Status END,
		ObjID, Severity, Occurrence
	  FROM dbo.Event (NOLOCK) 
	   WHERE JobID = @jobid 
	   AND Status&0x80000000=0  
	SELECT @myerror = @@ERROR, @tmpjevtcount = @@rowcount
	IF (@myerror <> 0)
	BEGIN
	  IF (@batch=0 OR @nq_debug=1)
	    RAISERROR('del_childjob: failed to insert into #tmpjevt for JobID=%d', 18, -1, @jobid) 
	  ROLLBACK TRANSACTION del_childjob
	  COMMIT TRANSACTION del_childjob
	  exec master..nqp_sp_error @pidx
	  RETURN -1
	END
END

IF (@pur_dat = 1)
BEGIN
	CREATE TABLE #tmpjdat(JobID int, DataID int)
	INSERT #tmpjdat(JobID, DataID) SELECT JobID, DataID
	FROM dbo.DataHeader (NOLOCK) WHERE JobID = @jobid
	SELECT @myerror = @@ERROR, @tmpjdatcount = @@rowcount
	IF (@myerror <> 0)
	BEGIN
	  IF (@batch=0 OR @nq_debug=1)
	    RAISERROR('del_childjob: failed to insert into #tmpjdat for JobID=%d', 18, -1, @jobid) 
	  ROLLBACK TRANSACTION del_childjob
	  COMMIT TRANSACTION del_childjob
	  exec master..nqp_sp_error @pidx
	  RETURN -1
	END
END


EXEC @rc = dbo.UpdateJobErrorCount 0, @jobid
IF (@rc<>0 OR @@ERROR <> 0 OR @rc IS NULL)
BEGIN
    IF (@batch=0 OR @nq_debug=1)
      RAISERROR('del_childjob: failed to delete JobErrorCount, jobid %d', 18, -1, @jobid) 
      ROLLBACK TRANSACTION del_childjob
      COMMIT TRANSACTION del_childjob
      exec master..nqp_sp_error @pidx
      RETURN -1
END

IF (@parentjobid = 0)
BEGIN
  
  UPDATE dbo.Job SET Status=(0x08000000) WHERE JobID=@jobid
  IF (@@ERROR<>0)
  BEGIN
    IF (@batch=0 OR @nq_debug=1)
      RAISERROR('del_childjob: failed to delete jobid %d', 18, -1, @jobid) 
    ROLLBACK TRANSACTION del_childjob
    COMMIT TRANSACTION del_childjob
    exec master..nqp_sp_error @pidx
    RETURN -1
  END
  GOTO purgedataevent
END


EXEC @rc = dbo.DelActionTmplCascade @jobid,@batch
IF (@rc<>0 OR @@ERROR <> 0 OR @rc IS NULL)
BEGIN
  IF (@batch=0 OR @nq_debug=1)
    RAISERROR('del_childjob: DelActionTmplCascade failed for jobid %d', 18, -1, @jobid) 
  ROLLBACK TRANSACTION del_childjob
  COMMIT TRANSACTION del_childjob
	exec master..nqp_sp_error @pidx
	RETURN -1
END


UPDATE dbo.Job SET Status=(0x08000000) WHERE JobID=@jobid
IF (@@ERROR<>0)
BEGIN
  IF (@batch=0 OR @nq_debug=1)
    RAISERROR('del_childjob: failed to delete jobid %d', 18, -1, @jobid) 
  ROLLBACK TRANSACTION del_childjob
  COMMIT TRANSACTION del_childjob
	exec master..nqp_sp_error @pidx
	RETURN -1
END


IF ((SELECT COUNT(*) FROM dbo.Job WHERE ParentJobID=@parentjobid AND Status&0x08000000=0) = 0)
BEGIN
	IF (@@ERROR<>0)
	BEGIN
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('del_childjob: failed in IF ((SELECT COUNT(*) FROM dbo.Job WHERE ParentJobID=... parentjobid %d',
				18, -1, @parentjobid) 
		ROLLBACK TRANSACTION del_childjob
		COMMIT TRANSACTION del_childjob
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
	
	
	EXEC @rc = MPex_DeleteParamOverrides @parentjobid,@versid,@entitytype
	IF (@rc <> 0)
	BEGIN
		RAISERROR('del_childjob: failed to delete overrides for parent %d', 18, -1, @parentjobid) 
		ROLLBACK TRANSACTION del_childjob
		COMMIT TRANSACTION del_childjob
		exec master..nqp_sp_error @pidx
		RETURN -1
	END	

	IF (@pur_evt = 1)
	BEGIN


		INSERT #tmpjevt (JobID, EventID, OldEventStatus, ObjID, Severity, Occurrence)
		 SELECT JobID, EventID, CASE WHEN ParentEventID IS NULL THEN 2 ELSE Status END,
			ObjID, Severity, Occurrence
		  FROM dbo.Event (NOLOCK) 
		   WHERE JobID = @parentjobid 
		   AND Status&0x80000000=0
		  IF (@@ERROR<>0)
		  BEGIN
		    IF (@batch=0 OR @nq_debug=1)
		      RAISERROR('del_childjob: failed to insert into #tmpjevt for parentjobid %d', 18, -1, @parentjobid) 
		    ROLLBACK TRANSACTION del_childjob
		    COMMIT TRANSACTION del_childjob
				exec master..nqp_sp_error @pidx
				RETURN -1
		  END
	END

	IF (@pur_dat = 1)
	BEGIN
		INSERT #tmpjdat (JobID, DataID) 
		 SELECT JobID, DataID
		  FROM dbo.DataHeader (NOLOCK) 
		   WHERE JobID = @parentjobid
		  IF (@@ERROR<>0)
		  BEGIN
		    IF (@batch=0 OR @nq_debug=1)
		      RAISERROR('del_childjob: failed to insert into #tmpjdat for parentjobid %d', 18, -1, @parentjobid) 
		    ROLLBACK TRANSACTION del_childjob
		    COMMIT TRANSACTION del_childjob
				exec master..nqp_sp_error @pidx
				RETURN -1
		  END
	END


	DECLARE @vjobid int, @mpid int
	SELECT @vjobid = VirtualJobID FROM dbo.Job WHERE JobID=@parentjobid
	IF (@vjobid IS NULL)
	BEGIN
		EXEC @rc = dbo.DelActionTmplCascade @parentjobid,@batch
		IF (@rc<>0 OR @@ERROR <> 0 OR @rc IS NULL)
		BEGIN
			IF (@batch=0 OR @nq_debug=1)
			  RAISERROR('del_childjob: DelActionTmplCascade failed for jobid %d', 18, -1, @parentjobid) 
			ROLLBACK TRANSACTION del_childjob
			COMMIT TRANSACTION del_childjob
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
		UPDATE dbo.Job SET Status=(0x08000000) WHERE JobID=@parentjobid 
		IF (@@ERROR<>0)
		BEGIN
			IF (@batch=0 OR @nq_debug=1)
			  RAISERROR('del_childjob: failed to delete parent job %d, job %d', 18, -1, @parentjobid,@jobid) 
			ROLLBACK TRANSACTION del_childjob
			COMMIT TRANSACTION del_childjob
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
	END
	ELSE
	BEGIN
		SELECT @mpid = MonitoringPolicyID FROM dbo.VirtualJob WHERE VirtualJobID = @vjobid
		IF (@mpid IS NULL)
		BEGIN
			EXEC @rc = dbo.DelActionTmplCascade @parentjobid,@batch
			IF (@rc<>0 OR @@ERROR <> 0 OR @rc IS NULL)
			BEGIN
				IF (@batch=0 OR @nq_debug=1)
				  RAISERROR('del_childjob: DelActionTmplCascade failed for jobid %d', 18, -1, @parentjobid) 
				ROLLBACK TRANSACTION del_childjob
				COMMIT TRANSACTION del_childjob
				exec master..nqp_sp_error @pidx
				RETURN -1
			END
			UPDATE dbo.Job SET Status=(0x08000000) WHERE JobID=@parentjobid 
			IF (@@ERROR<>0)
			BEGIN
				IF (@batch=0 OR @nq_debug=1)
				  RAISERROR('del_childjob: failed to delete parent job %d, job %d', 18, -1, @parentjobid,@jobid) 
				ROLLBACK TRANSACTION del_childjob
				COMMIT TRANSACTION del_childjob
				exec master..nqp_sp_error @pidx
				RETURN -1
			END
		END
		ELSE
		BEGIN

			UPDATE dbo.Job SET Status = (Status|0x08000000) WHERE JobID = @parentjobid
			IF (@@ERROR<>0)
			BEGIN
				IF (@batch=0 OR @nq_debug=1)
				  RAISERROR('del_childjob: failed to update status for parent job %d, job %d', 18, -1, @parentjobid,@jobid) 
				ROLLBACK TRANSACTION del_childjob
				COMMIT TRANSACTION del_childjob
				exec master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END

END
IF (@@ERROR<>0)
BEGIN
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('del_childjob: failed in IF ((SELECT COUNT(*) FROM dbo.Job WHERE ParentJobID=... parentjobid %d',
			18, -1, @parentjobid) 
	ROLLBACK TRANSACTION del_childjob
	COMMIT TRANSACTION del_childjob
	exec master..nqp_sp_error @pidx
	RETURN -1
END

EXEC @rc = dbo.set_parentjobrecountstatus @parentjobid,1 
IF (@rc<>0 OR @@ERROR <> 0 OR @rc IS NULL)
BEGIN
	IF (@batch=0 OR @nq_debug=1)
	    RAISERROR('del_childjob: set_parentjobrecountstatus failed for jobid %d', 18, -1, @parentjobid) 
	ROLLBACK TRANSACTION del_childjob
	COMMIT TRANSACTION del_childjob
	exec master..nqp_sp_error @pidx
	RETURN -1
END





IF ((SELECT COUNT(*) FROM dbo.Job WHERE ParentJobID=@parentjobid AND Status&0x88000000=0)=1)
BEGIN
	IF (@@ERROR<>0)
	BEGIN
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('del_childjob: failed in IF ((SELECT ChildCount FROM dbo.Job WHERE ... JobID %d',
				18, -1, @parentjobid) 
		ROLLBACK TRANSACTION del_childjob
		COMMIT TRANSACTION del_childjob
		exec master..nqp_sp_error @pidx
		RETURN -1
	END

  UPDATE dbo.Job
    SET MachineObjID=(SELECT J.MachineObjID FROM dbo.Job J WHERE J.ParentJobID=@parentjobid AND Status&0x88000000=0)
    WHERE JobID=@parentjobid
  IF (@@ERROR<>0)
  BEGIN
    IF (@batch=0 OR @nq_debug=1)
      RAISERROR('del_childjob: failed to update machineobjid of jobid %d',18,-1,@parentjobid)
    ROLLBACK TRANSACTION del_childjob
    COMMIT TRANSACTION del_childjob
		exec master..nqp_sp_error @pidx
		RETURN -1
  END
END
IF (@@ERROR<>0)
BEGIN
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('del_childjob: failed in IF ((SELECT ChildCount FROM dbo.Job WHERE ... JobID %d',
			18, -1, @parentjobid) 
	ROLLBACK TRANSACTION del_childjob
	COMMIT TRANSACTION del_childjob
	exec master..nqp_sp_error @pidx
	RETURN -1
END



IF EXISTS (SELECT JobID FROM dbo.Job WHERE JobID=@parentjobid AND Status&0x08000000=0)
BEGIN
	IF (@@ERROR<>0)
	BEGIN
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('del_childjob: failed in IF EXISTS (SELECT JobID FROM...', 18, -1) 
		ROLLBACK TRANSACTION del_childjob
		COMMIT TRANSACTION del_childjob
		exec master..nqp_sp_error @pidx
		RETURN -1
	END

	
	IF NOT EXISTS (SELECT JobID FROM dbo.Job WHERE ParentJobID=@parentjobid AND VersID=@versid AND Status&0x08000000=0)
	BEGIN
		IF (@@ERROR<>0)
		BEGIN
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('del_childjob: failed in IF NOT EXISTS (SELECT JobID FROM dbo.Job WHERE ParentJobID=...',
					18, -1) 
			ROLLBACK TRANSACTION del_childjob
			COMMIT TRANSACTION del_childjob
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
		Set Rowcount 1
		SELECT @p_buildid = BuildID,@p_sourceid = SourceID From dbo.Job Where ParentJobID = @parentjobid
					And Status & 0x08000000=0 And VersID <> @versid
		Set Rowcount 0
		UPDATE dbo.Job
		SET VersID       = VersID ^ @versid,
			SourceID = @p_sourceid,
			BuildID  = @p_buildid,
			ModificationTime = @mt
			WHERE JobID=@parentjobid
		IF (@@ERROR<>0)
		BEGIN
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('del_childjob: failed to update Job table for jobid %d', 18, -1, @jobid) 
			ROLLBACK TRANSACTION del_childjob
			COMMIT TRANSACTION del_childjob
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
	END
	
	IF NOT EXISTS (SELECT JobID FROM dbo.Job WHERE ParentJobID=@parentjobid AND LangID=@langid AND Status&0x08000000=0)
	BEGIN
		IF (@@ERROR<>0)
		BEGIN
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('del_childjob: failed in IF NOT EXISTS (SELECT JobID FROM dbo.Job WHERE ParentJobID=...',
					18, -1) 
			ROLLBACK TRANSACTION del_childjob
			COMMIT TRANSACTION del_childjob
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
		UPDATE dbo.Job
		SET LangID = LangID ^ @langid,
		    ModificationTime = @mt
		WHERE JobID=@parentjobid
		IF (@@ERROR<>0)
		BEGIN
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('del_childjob: failed to update Job table for jobid %d', 18, -1, @jobid) 
			ROLLBACK TRANSACTION del_childjob
			COMMIT TRANSACTION del_childjob
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
	END
END
IF (@@ERROR<>0)
BEGIN
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('del_childjob: failed in IF EXISTS (SELECT JobID FROM...', 18, -1) 
	ROLLBACK TRANSACTION del_childjob
	COMMIT TRANSACTION del_childjob
	exec master..nqp_sp_error @pidx
	RETURN -1
END


UPDATE dbo.JobObject
 SET Status = Status | 0x08000000
  WHERE JobID = @jobid
IF (@@ERROR<>0)
BEGIN
  IF (@batch=0 OR @nq_debug=1)
    RAISERROR('del_childjob: failed to mark-deleted JobObject for jobid %d', 18, -1, @jobid) 
  ROLLBACK TRANSACTION del_childjob
  COMMIT TRANSACTION del_childjob
	exec master..nqp_sp_error @pidx
	RETURN -1
END

purgedataevent:

IF (@val = 1) 
BEGIN
	EXEC @rc = dbo.CreateJobHistory @jobid, @ksname, @status, 'Delete', @versid, @buildid, @sourceid
	IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
	BEGIN
		IF (@batch=0 OR @nq_debug=1)
		  RAISERROR('del_childjob: CreateJobHistory failed, jobid %d',18,-1,@jobid)
		ROLLBACK TRANSACTION del_childjob
		COMMIT TRANSACTION del_childjob
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
END

IF (@pur_evt = 1) AND (@tmpjevtcount>0)
BEGIN

	 
		UPDATE dbo.Event
		SET ModificationTime = @mt, 
			Status=Status|0x80000000  
		FROM #tmpjevt
		WHERE #tmpjevt.EventID = dbo.Event.EventID
		IF (@@ERROR <> 0)
		BEGIN
		  IF (@batch=0 OR @nq_debug=1)
			RAISERROR('del_childjob: failed to delete event with jobid %d', 18, -1, @jobid) 
		  ROLLBACK TRANSACTION del_childjob
		  COMMIT TRANSACTION del_childjob
			exec master..nqp_sp_error @pidx
			RETURN -1
		END


		EXEC @rc = dbo.GetGlobalSeverity @c1min out,@c1max out, @c2min out, @c2max out, @c3min out,@c3max out, @c4min out, @c4max out
		IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
		BEGIN
		  IF (@batch=0 OR @nq_debug=1)
			RAISERROR('del_childjob: failed to get all severity level preferences, jobid %d',18,-1, @jobid)
		  ROLLBACK TRANSACTION del_childjob
		  COMMIT TRANSACTION del_childjob
			exec master..nqp_sp_error @pidx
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
			FROM #tmpjevt 
			 WHERE OldEventStatus & 0xF = 0  
			  GROUP by ObjID)
			AS R(ObjID, C1Event, C2Event, C3Event, C4Event)
		WHERE dbo.Object.ObjID = R.ObjID
		IF (@@ERROR <> 0)
		BEGIN
		  IF (@batch=0 OR @nq_debug=1)
			RAISERROR('del_childjob: failed to update EventCount of Object, jobid %d',18,-1, @jobid)
		  ROLLBACK TRANSACTION del_childjob
		  COMMIT TRANSACTION del_childjob
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
END 

IF (@pur_dat = 1) AND (@tmpjdatcount > 0)
BEGIN

	DELETE dbo.DataLogon 
	FROM #tmpjdat
	WHERE #tmpjdat.DataID = dbo.DataLogon.DataID
	IF (@@ERROR <> 0)
	BEGIN
	  IF (@batch=0 OR @nq_debug=1)
		RAISERROR('del_childjob: failed to delete DataLogon associated with jobid %d',18,-1, @jobid)
		ROLLBACK TRANSACTION del_childjob
		COMMIT TRANSACTION del_childjob
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
	EXEC master..nq_time @mt output
	Update dbo.DataHeader 
	Set dbo.DataHeader.Status = dbo.DataHeader.Status | 0x08000000,
	dbo.DataHeader.StreamID = CASE WHEN dbo.DataHeader.StreamID > 900000000 THEN dbo.DataHeader.StreamID ELSE dbo.DataHeader.StreamID + @mt END
	FROM #tmpjdat
	WHERE #tmpjdat.DataID = dbo.DataHeader.DataID
	IF (@@ERROR <> 0)
	BEGIN
	  IF (@batch=0 OR @nq_debug=1)
		RAISERROR('del_childjob: failed to mark delete DataHeader associated with jobid %d',18,-1, @jobid)
		ROLLBACK TRANSACTION del_childjob
		COMMIT TRANSACTION del_childjob
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
	UPDATE dbo.modtime
		SET del=CASE WHEN @mt>del THEN @mt ELSE del END
		WHERE tabid=4 
	IF (@@ERROR <> 0)
	BEGIN
	  IF (@batch=0 OR @nq_debug=1)
		RAISERROR('del_childjob: fail to update moditme for mark delete dataheader.',18,-1)
		ROLLBACK TRANSACTION del_childjob
		COMMIT TRANSACTION del_childjob
		exec master..nqp_sp_error @pidx
		RETURN -1 
	END
	INSERT dbo.DataHeaderDeleted (DataID, JobID, MCMachineObjID, StreamID, StreamName, ModificationTime)
		SELECT A.DataID, A.JobID, A.MCMachineObjID, A.StreamID, A.StreamName, @mt
		FROM dbo.DataHeader A,#tmpjdat B where A.DataID = B.DataID
	IF (@@ERROR <> 0)
	BEGIN
	  IF (@batch=0 OR @nq_debug=1)
		RAISERROR('del_childjob: fail to insert DataHeaderDeleted.',18,-1)
		ROLLBACK TRANSACTION del_childjob
		COMMIT TRANSACTION del_childjob
		exec master..nqp_sp_error @pidx
		RETURN -1 
	END
END 
COMMIT TRANSACTION del_childjob

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


