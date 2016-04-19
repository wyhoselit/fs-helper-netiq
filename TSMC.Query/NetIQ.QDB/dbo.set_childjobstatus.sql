IF OBJECT_ID ( 'dbo.set_childjobstatus', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[set_childjobstatus]
GO


CREATE PROCEDURE [dbo].[set_childjobstatus]
	@jobid int,
	@newstatus int,	
	@origstatus int,
	@batch int = 1,
	@accountName nvarchar(256) = ''
WITH ENCRYPTION
AS

DECLARE @rc int,@oldstatus int, @now int, @machineobjid int, @ksname varchar(256), @val int
DECLARE @stime int, @pidx int, @status int, @versid int, @buildid varchar(20), @sourceid int

EXEC master..nq_now @now output
EXEC master..nqp_sp_try 'set_childjobstatus', @pidx output, @stime output

EXEC @rc = dbo.GetGlobalPref 28 , @val output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RETURN -1
END

DECLARE @nq_debug int
EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('failed dbo.GetGlobalPref 9999; @rc %d.', 18, -1, @rc)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

SELECT @ksname = KSName, @oldstatus = Status, @machineobjid = MachineObjID,
	   @versid = VersID, @buildid = BuildID, @sourceid = SourceID
  FROM dbo.Job 
	WHERE JobID = @jobid AND Status&0x08000000=0 AND ParentJobID IS NOT NULL

IF ((@@ROWCOUNT <>1) OR (@@ERROR <> 0))
BEGIN
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('set_childjobstatus: invalid child jobid %d', 18, -1, @jobid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END



BEGIN
	exec @rc = dbo.nqListUserRole
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		exec master..nqp_sp_error @pidx
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('set_childjobstatus: nqListUserRole err. jobid %d', 18, -1, @jobid)
		RETURN -1023
	END
END

IF EXISTS(SELECT * FROM dbo.SExRight S, dbo.SUserRole R WHERE S.RoleID = R.RoleID AND MachineObjID = @machineobjid AND RightID = 1001 AND UserName=USER_NAME())
BEGIN
	exec master..nqp_sp_error @pidx
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('set_childjobstatus: User does not have the right to start and stop jobs on the machine with machineobjid %d', 18, -1, @machineobjid)
	RETURN -1023
END

IF (@@ERROR <> 0) 
BEGIN
	exec master..nqp_sp_error @pidx
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('set_childjobstatus: error in SELECT * FROM dbo.SExRight S, dbo.SUserRole R WHERE S.RoleID = R.RoleID AND MachineObjID = @machineobjid AND RightID = 1001 AND UserName=USER_NAME(); machineobjid %d', 18, -1, @machineobjid)
	RETURN -1
END

IF ((@oldstatus&0xFF) <> (@origstatus&0xFF))
BEGIN	
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('set_childjobstatus: the status of job %d is %d, not %d',18,-1,@jobid,@oldstatus,@origstatus)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

BEGIN TRANSACTION set_childjobstatus
SAVE TRANSACTION set_childjobstatus


IF (@oldstatus&1=1 AND @newstatus=8)
BEGIN
  UPDATE dbo.Job
    SET Status = (@oldstatus & 0xFFFFFF00 | @newstatus),	
	PauseUserID = SUSER_SID(@accountName)
	WHERE JobID = @jobid
	IF (@@ERROR<>0) GOTO err
	IF (@oldstatus&0x80000001  = 1 ) 
	BEGIN
		EXEC @rc = dbo.UpdateJobCountEx @jobid,-1,@batch
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
			GOTO err
	END
	
	IF (@val = 1) 
	BEGIN
		select @status = (@oldstatus & 0xFFFFFF00 | @newstatus)
		EXEC @rc = dbo.CreateJobHistory @jobid, @ksname, @status, 'Stopped', @versid, @buildid, @sourceid, @accountName
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			ROLLBACK TRANSACTION set_childjobstatus
			COMMIT TRANSACTION set_childjobstatus
			EXEC master..nqp_sp_error @pidx
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('set_childjobstatus: CreateJobHistory failed, jobid %d',18,-1,@jobid)
			RETURN -1
		END
	END
	IF (@nq_debug = 1)
	BEGIN
		EXEC dbo.verifyJob @jobid, 'set_childjobstatus'
		IF (@@trancount = 0) 
		BEGIN
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
	END

	COMMIT TRANSACTION set_childjobstatus
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
END


IF ((@oldstatus&0xFF=0 OR @oldstatus&16=16 OR @oldstatus&128=128 OR @oldstatus&4=4 OR @oldstatus&64=64) AND @newstatus=2)
BEGIN
  UPDATE dbo.Job
    SET Status = (@oldstatus & 0xFFFFF900 | @newstatus) 
    WHERE JobID = @jobid 
	IF (@@ERROR<>0) GOTO err
	
	IF (@val = 1) 
	BEGIN
		select @status = (@oldstatus & 0xFFFFF900 | @newstatus)
		EXEC @rc = dbo.CreateJobHistory @jobid, @ksname, @status, 'Re-Start', @versid, @buildid, @sourceid, @accountName
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			ROLLBACK TRANSACTION set_childjobstatus
			COMMIT TRANSACTION set_childjobstatus
			EXEC master..nqp_sp_error @pidx
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('set_childjobstatus: CreateJobHistory failed, jobid %d',18,-1,@jobid)
			RETURN -1
		END
	END
	IF (@nq_debug = 1)
	BEGIN
		EXEC dbo.verifyJob @jobid, 'set_childjobstatus'
		IF (@@trancount = 0) 
		BEGIN
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
	END

	COMMIT TRANSACTION set_childjobstatus
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
END



IF (@newstatus=32 AND @oldstatus&0xFF<>1)
BEGIN
  UPDATE dbo.Job
    SET Status = (@oldstatus & 0xFFFFF900 | 16), 
	StopUserID = SUSER_SID(@accountName),
	StopTime = @now
	WHERE JobID = @jobid 
	IF (@@ERROR<>0) GOTO err
	IF (@oldstatus&0x80000001  = 1 ) 
	BEGIN
		EXEC @rc = dbo.UpdateJobCountEx @jobid,-1,@batch
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
			GOTO err
	END
	IF (@oldstatus&0x100=0x100) 
	BEGIN
		EXEC @rc = dbo.DeleteJob @jobid,1,@batch
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
			GOTO err
	END

	IF (@nq_debug = 1)
	BEGIN
		EXEC dbo.verifyJob @jobid, 'set_childjobstatus'
		IF (@@trancount = 0) 
		BEGIN
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
	END

	COMMIT TRANSACTION set_childjobstatus
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
END
COMMIT TRANSACTION set_childjobstatus




exec master..nqp_sp_done @pidx, @stime
RETURN 0



err:
	ROLLBACK TRANSACTION set_childjobstatus
	COMMIT TRANSACTION set_childjobstatus
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('set_childjobstatus: failed to update Job table, jobid %d, orig status %x, new status %d',18,-1,@jobid,@origstatus,@newstatus)
	exec master..nqp_sp_error @pidx
	RETURN -1



GO


