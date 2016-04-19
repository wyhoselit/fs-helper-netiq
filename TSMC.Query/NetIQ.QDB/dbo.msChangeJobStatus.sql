IF OBJECT_ID ( 'dbo.msChangeJobStatus', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[msChangeJobStatus]
GO


CREATE PROCEDURE [dbo].[msChangeJobStatus]
	@jobid int,
	@newstatus int
WITH ENCRYPTION
AS
DECLARE @oldstatus int, @now int, @parentjobid int, @pidx int, @stime int, @running_detail int, @delaction int
DECLARE @rc int
DECLARE @nq_debug int
EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	RAISERROR('msChangeJobStatus: failed dbo.GetGlobalPref 9999; jobid %d.', 18, -1, @jobid)
	SELECT @nq_debug = 0
END

SELECT @delaction = val FROM dbo.GlobalPref WHERE id=15


SELECT @oldstatus = Status,@parentjobid=ParentJobID FROM dbo.Job (NOLOCK) WHERE JobID=@jobid AND Status&0x08000000=0
IF ((@@ROWCOUNT <> 1) OR (@@ERROR <> 0))
BEGIN
	RAISERROR('msChangeJobStatus: invalid JobID %d', 18, -1, @jobid)
	RETURN -1
END

IF (@oldstatus = @newstatus OR @parentjobid IS NULL)
BEGIN
	
	RETURN 0
END



BEGIN TRANSACTION msChangeJobStatus
SAVE TRANSACTION msChangeJobStatus
exec master..nqp_sp_try 'msChangeJobStatus', @pidx output, @stime output







EXEC master..nq_now @now output

IF (@newstatus&0xFF=0)
BEGIN
	UPDATE dbo.Job SET Status = (Status&0xFF)|@newstatus WHERE JobID=@jobid
	IF (@@ERROR<>0) GOTO err
	goto done
END


 

SELECT @running_detail = @newstatus & 0x00000600
SELECT @newstatus = @newstatus & 0xFFFFF9FF

 
IF ((@oldstatus&0xFF=1 OR @oldstatus&0xFF=4) AND @newstatus=64)
BEGIN
  UPDATE dbo.Job
    SET Status = (@oldstatus & 0xDFFFF900 | @newstatus),
        PauseTime=@now
    WHERE JobID = @jobid
	IF (@@ERROR<>0) GOTO err
	IF (@oldstatus&0x800000FF  = 1 ) 
	BEGIN
		EXEC @rc = dbo.UpdateJobCountEx @jobid, -1
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
			GOTO err
	END
	IF (@oldstatus&0x100=0x100 OR (@delaction=0 AND @oldstatus&0x80000000<>0)) 
	BEGIN
		EXEC @rc = dbo.DeleteJob @jobid
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
			GOTO err
	END
	goto done
END

IF (((@oldstatus & 0xFF = 2) OR (@oldstatus & 0xFF = 0)) AND @newstatus = 1)
BEGIN
  UPDATE dbo.Job
    SET Status = (@oldstatus & 0xDFFFF900 | @newstatus | @running_detail),
	LastRunTime = @now
    WHERE JobID = @jobid 
	IF (@@ERROR<>0) GOTO err
	UPDATE dbo.Job SET LastRunTime = @now WHERE JobID = (SELECT MasterJobID FROM dbo.Job WHERE JobID = @jobid)
	IF (@@ERROR<>0) GOTO err
	
	IF (@oldstatus&0x80000000  = 0)
	BEGIN
		EXEC @rc = dbo.UpdateJobCountEx @jobid,1	 
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
			GOTO err
	END
	goto done
END

IF ((@oldstatus & 0xFF = 1) AND (@newstatus = 1) AND ((@oldstatus&0x00000600) <> @running_detail))
BEGIN
  UPDATE dbo.Job
    SET Status = (@oldstatus & 0xDFFFF900 | @newstatus | @running_detail),
	LastRunTime = @now
    WHERE JobID = @jobid
	IF (@@ERROR<>0) GOTO err

	UPDATE dbo.Job SET LastRunTime = @now WHERE JobID = (SELECT MasterJobID FROM dbo.Job WHERE JobID = @jobid)
	IF (@@ERROR<>0) GOTO err
	

	goto done
END

IF ((@oldstatus&0xFF = 0 OR @oldstatus&0xFF = 4) AND @newstatus=2) 
BEGIN
  UPDATE dbo.Job 
    SET Status = (@oldstatus & 0xDFFFF900 | @newstatus) 
    WHERE JobID = @jobid
	IF (@@ERROR<>0) GOTO err
	goto done
END

IF ((@oldstatus&0xFF = 1 OR @oldstatus&0xFF = 8) AND @newstatus = 4)
BEGIN
  UPDATE dbo.Job
    SET Status = (@oldstatus & 0xDFFFF900 | @newstatus),
	PauseTime = @now
    WHERE JobID = @jobid   
	IF (@@ERROR<>0) GOTO err
	IF (@oldstatus&0x800000FF  = 1 ) 
	BEGIN
		EXEC @rc = dbo.UpdateJobCountEx @jobid, -1
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
			GOTO err
	END
	IF (@oldstatus&0x100=0x100 OR (@delaction=0 AND @oldstatus&0x80000000<>0)) 
	BEGIN
		EXEC @rc = dbo.DeleteJob @jobid
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
			GOTO err
	END
	goto done
END

IF (@oldstatus&0xFF=32 AND @newstatus=16) 
BEGIN 
  UPDATE dbo.Job
    SET Status = (@oldstatus & 0xDFFFF900 | @newstatus),
	StopTime = @now
    WHERE JobID = @jobid 
	IF (@@ERROR<>0) GOTO err
	IF (@oldstatus&0x100=0x100 OR (@delaction=0 AND @oldstatus&0x80000000<>0)) 
	BEGIN
		EXEC @rc = dbo.DeleteJob @jobid
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
			GOTO err
	END
	goto done
END

IF (@oldstatus & 0xFF = 8 AND @newstatus = 1)
BEGIN
	
	
  UPDATE dbo.Job
    SET Status = CASE WHEN @running_detail=0 THEN (@oldstatus & 0xDFFFFF00 | @newstatus) ELSE (@oldstatus & 0xDFFFF900 | @newstatus|@running_detail) END
    WHERE JobID = @jobid
	IF (@@ERROR<>0) GOTO err
	
	IF (@oldstatus&0x80000000  = 0)
	BEGIN
		EXEC @rc = dbo.UpdateJobCountEx @jobid,1	
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
			GOTO err
	END
	goto done
END
 
IF ((@oldstatus&0xFF<=8 OR @oldstatus&0xFF=64 OR @oldstatus&0xFF=128) AND @newstatus=128)
BEGIN
  UPDATE dbo.Job
    SET Status = (@oldstatus & 0xDFFFF900 | @newstatus),
        PauseTime=@now
    WHERE JobID = @jobid
	IF (@@ERROR<>0) GOTO err
	IF (@oldstatus&0x800000FF  = 1 ) 
	BEGIN
		EXEC @rc = dbo.UpdateJobCountEx @jobid, -1
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
			GOTO err
	END
	IF (@oldstatus&0x100=0x100 OR (@delaction=0 AND @oldstatus&0x80000000<>0)) 
	BEGIN
		EXEC @rc = dbo.DeleteJob @jobid
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
			GOTO err
	END
	goto done
END

IF (@oldstatus&0xFF=2 AND @newstatus=64)
BEGIN
  UPDATE dbo.Job
    SET Status = (@oldstatus & 0xDFFFF900 | @newstatus),
        LastRunTime = @now-2,  
	PauseTime = @now
    WHERE JobID = @jobid
	IF (@@ERROR<>0) GOTO err
	UPDATE dbo.Job SET LastRunTime = @now-2, PauseTime = @now WHERE JobID = (SELECT MasterJobID FROM dbo.Job WHERE JobID = @jobid)
	IF (@@ERROR<>0) GOTO err
	
	IF (@oldstatus&0x100=0x100 OR (@delaction=0 AND @oldstatus&0x80000000<>0)) 
	BEGIN
		EXEC @rc = dbo.DeleteJob @jobid
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
			GOTO err
	END
	goto done
END

IF (((@oldstatus&0xFF=1) OR (@oldstatus&0xFF=64)) AND @newstatus=1)
BEGIN
	
	goto done
END
exec master..nqp_sp_error @pidx
RAISERROR('msChangeJobStatus (jobid %d): invalid state transition: status 0x%x cannot be changed to new status 0x%x',18,-1,@jobid,@oldstatus,@newstatus)
ROLLBACK TRANSACTION msChangeJobStatus
COMMIT TRANSACTION msChangeJobStatus
RETURN -1
err:
	ROLLBACK TRANSACTION msChangeJobStatus 
	COMMIT TRANSACTION msChangeJobStatus 
	exec master..nqp_sp_error @pidx
	RAISERROR('msChangeJobStatus (jobid %d): failed to set Job.Status from 0x%x to 0x%x',18,-1,@jobid,@oldstatus,@newstatus)
	RETURN -1
done:
	IF (@parentjobid > 0)
	BEGIN
		EXEC @rc = dbo.set_parentjobrecountstatus @parentjobid, 1 
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			ROLLBACK TRANSACTION msChangeJobStatus
			COMMIT TRANSACTION msChangeJobStatus
			exec master..nqp_sp_error @pidx
			RAISERROR('msChangeJobStatus (parentjobid %d): dbo.set_parentjobrecountstatus @parentjobid - failed',18,-1,@parentjobid)
			RETURN -1
		END
	END

	IF (@nq_debug = 1)
	BEGIN
		EXEC dbo.verifyJob @jobid, 'msChangeJobStatus'
		IF (@@trancount = 0) 
		BEGIN
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
	END

	COMMIT TRANSACTION msChangeJobStatus
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0


GO


