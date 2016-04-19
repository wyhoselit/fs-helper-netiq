IF OBJECT_ID ( 'dbo.msChangeJobStatusEx', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[msChangeJobStatusEx]
GO


CREATE PROCEDURE [dbo].[msChangeJobStatusEx]
	@jobid int,
	@newstatus int,
	@stoptime int = 0,
	@batch int = 1
WITH ENCRYPTION
AS
SET NOCOUNT ON


IF (@stoptime > 0 AND @newstatus & 0xFF = 4) 
BEGIN








	DECLARE @recordedStopTime int
	SELECT @recordedStopTime = ISNULL(MCPauseTime,-1) FROM dbo.Job WHERE JobID = @jobid

	IF (@recordedStopTime >= @stoptime - 5)
	BEGIN
		RETURN 0
	END
END


DECLARE @oldstatus int, @now int, @parentjobid int, @pidx int, @stime int, 
	@running_detail int, @delaction int, @machineobjid int


DECLARE @val int, @rc int
DECLARE @oldStatusStr VARCHAR(15), @newStatusStr VARCHAR(40), 
	@w_ksname VARCHAR(256), @w_versid int, @w_buildid varchar(20), @w_sourceid int


DECLARE @nq_debug int
EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('failed dbo.GetGlobalPref 9999; @rc %d.', 18, -1, @rc)
	RETURN -1
END

exec master..nqp_sp_try 'msChangeJobStatusEx', @pidx output, @stime output
BEGIN TRANSACTION msChangeJobStatusEx
SAVE TRANSACTION msChangeJobStatusEx











SELECT @rc=0 FROM dbo.Job(TABLOCKX) 
IF (@newstatus & 0x80 = 0x80) 
BEGIN	
	DECLARE @w_rc int
	EXEC @w_rc = dbo.UpdateJobErrorCount 1, @jobid 
	IF (@@ERROR<>0 OR @w_rc<>0 OR @w_rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION msChangeJobStatusEx
		COMMIT TRANSACTION msChangeJobStatusEx
		EXEC master..nqp_sp_error @pidx
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('msChangeJobStatusEx: Failed to execute dbo.UpdateJobErrorCount for JobID %d', 18, -1, @jobid)
		RETURN -1
	END
END
SELECT @delaction = val FROM dbo.GlobalPref (NOLOCK) WHERE id=15
SELECT @oldstatus = Status, @machineobjid = MachineObjID, @parentjobid=ParentJobID FROM dbo.Job WHERE JobID=@jobid AND Status&0x08000000=0
IF ((@@ROWCOUNT <> 1) OR (@@ERROR <> 0))
BEGIN
	ROLLBACK TRANSACTION msChangeJobStatusEx
	COMMIT TRANSACTION msChangeJobStatusEx
	EXEC master..nqp_sp_error @pidx
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('msChangeJobStatusEx: invalid JobID %d', 18, -1, @jobid)
	RETURN -1
END




IF (@parentjobid IS NULL)
BEGIN 
	COMMIT TRANSACTION msChangeJobStatusEx
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
END
IF (@parentjobid > 0)
BEGIN
	EXEC @rc = dbo.set_parentjobrecountstatus @parentjobid, 1  
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION msChangeJobStatusEx
		COMMIT TRANSACTION msChangeJobStatusEx
		exec master..nqp_sp_error @pidx
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('msChangeJobStatusEx: Error while dbo.set_parentjobrecountstatus @parentjobid; JobID %d', 18, -1, @parentjobid)
		RETURN -1
	END
END


EXEC @rc = dbo.GetGlobalPref 28 , @val output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION msChangeJobStatusEx
	COMMIT TRANSACTION msChangeJobStatusEx
	exec master..nqp_sp_error @pidx
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('msChangeJobStatusEx: Error while dbo.GetGlobalPref 28; JobID %d', 18, -1, @jobid)
	RETURN -1
END
IF (@val = 1)
BEGIN
	SELECT 	@oldStatusStr = CASE 
		WHEN @oldstatus & 0x1 = 0x1 THEN 'Running'
		WHEN @oldstatus & 0x2 = 0x2 THEN 'RunPending'
		WHEN @oldstatus & 0x4 = 0x4 THEN 'Stopped'
		WHEN @oldstatus & 0x8 = 0x8 THEN 'StopPending'
		WHEN @oldstatus & 0x80 = 0x80 THEN 'Error'
		ELSE 'Undefined' END,
		@newStatusStr = CASE 
		WHEN @newstatus & 0x1 = 0x1 THEN 'Running'
		WHEN @newstatus & 0x2 = 0x2 THEN 'RunPending'
		WHEN @newstatus & 0x4 = 0x4 THEN 'Stopped'
		WHEN @newstatus & 0x8 = 0x8 THEN 'StopPending'
		WHEN @newstatus & 0x80 = 0x80 THEN 'Error'
		ELSE 'Undefined' END
	SELECT @w_ksname = KSName, @w_versid= VersID, @w_buildid = BuildID, @w_sourceid = SourceID
	 FROM dbo.Job (NOLOCK)
	  WHERE JobID = @jobid
	SET @newStatusStr = 'MS From '+@oldStatusStr+' to '+@newStatusStr
	EXEC @rc = dbo.CreateJobHistory @jobid, @w_ksname, @newstatus, @newStatusStr , @w_versid, @w_buildid, @w_sourceid
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION msChangeJobStatusEx
		COMMIT TRANSACTION msChangeJobStatusEx
		exec master..nqp_sp_error @pidx
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('msChangeJobStatusEx: Error while dbo.CreateJobHistory; JobID %d', 18, -1, @jobid)
		RETURN -1
	END
END



IF (@oldstatus & 0x00000108 = 0x00000108)  AND (@newstatus&0x1 = 0x1) 
BEGIN
	UPDATE dbo.Job SET Status = Status WHERE JobID = @jobid
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION msChangeJobStatusEx
		COMMIT TRANSACTION msChangeJobStatusEx
		exec master..nqp_sp_error @pidx
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('msChangeJobStatusEx: Error while UPDATE dbo.Job SET Status = Status WHERE JobID = @jobid; JobID %d', 18, -1, @jobid)
		RETURN -1
	END
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('msChangeJobStatusEx (jobid %d): INFORMATIONAL: invalid state transition: status 0x%x cannot be changed to new status 0x%x',18,-1,@jobid,@oldstatus,@newstatus)
	COMMIT TRANSACTION msChangeJobStatusEx
	exec master..nqp_sp_error @pidx
	RETURN 0
END





IF (@oldstatus & 0x10100008 = 0x10000008 ) and (@newstatus & 0x201  = 0x201)
	GOTO done




IF @oldstatus&0x20000000 = 0x20000000  
BEGIN
	UPDATE dbo.Job SET Status=Status&0xDFFFFFFF WHERE JobID = @jobid
	IF (@@ERROR<>0) 
        BEGIN
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('msChangeJobStatusEx (jobid %d):(IF @oldstatus&0x20000000 = 0x20000000)failed to set Job.Status from 0x%x to 0x%x',18,-1,@jobid,@oldstatus,@newstatus)
		GOTO err
        END
	SELECT @oldstatus = @oldstatus&0xDFFFFFFF 
END


IF (@oldstatus = @newstatus)
BEGIN
	goto done
END


IF (@newstatus&0x80=0x80) AND ((@newstatus = 0x40) OR (@newstatus=0x4))

BEGIN
	goto done
END





IF ((@oldstatus&0xFF=8) and (@oldstatus&0x10000000 = 0x10000000) and (@newstatus=4)) 
BEGIN
	EXEC master..nq_now @now output
	UPDATE dbo.Job
	SET Status = (@oldstatus &  0xEFFFF100 | 0x2),
	    MCPauseTime = CASE WHEN @stoptime = 0 THEN @now ELSE @stoptime END
	WHERE JobID = @jobid
	IF (@@ERROR<>0) 
        BEGIN 
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('msChangeJobStatusEx (jobid %d):(IF ((@oldstatus&0xFF=8) and (@oldstatus&0x10000000 = 0x10000000) and (@newstatus=4)))failed to set Job.Status from 0x%x to 0x%x',18,-1,@jobid,@oldstatus,@newstatus)
		GOTO err
        END
	goto done
END

EXEC master..nq_now @now output


IF (@newstatus&0xFF=0)
BEGIN
	UPDATE dbo.Job SET Status = (Status&0xFF)|@newstatus WHERE JobID=@jobid
	IF (@@ERROR<>0) 
        BEGIN 
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('msChangeJobStatusEx (jobid %d):(IF (@newstatus&0xFF=0))failed to set Job.Status from 0x%x to 0x%x',18,-1,@jobid,@oldstatus,@newstatus)
		GOTO err
        END
	goto done
END

SELECT @running_detail = @newstatus & 0x00000600
SELECT @newstatus = @newstatus & 0xFFFFF9FF


IF (((@oldstatus & 0xFF = 2) OR (@oldstatus & 0xFF = 0)) AND @newstatus & 0xFF = 1)
BEGIN
  UPDATE dbo.Job
    SET Status = (@oldstatus & 0xDFFFF900 | @newstatus | @running_detail),
	LastRunTime = @now
    WHERE JobID = @jobid 
	IF (@@ERROR<>0) 
        BEGIN 
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('msChangeJobStatusEx (jobid %d):IF (((@oldstatus & 0xFF = 2) OR (@oldstatus... failed to set Job.Status from 0x%x to 0x%x',18,-1,@jobid,@oldstatus,@newstatus)
		GOTO err
        END
	Update dbo.Job SET LastRunTime = @now WHERE JobID = (SELECT MasterJobID FROM dbo.Job WHERE JobID = @jobid)
	IF (@@ERROR<>0) 
        BEGIN 
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('msChangeJobStatusEx (jobid %d): Failed to update MasterJob LastRunTime',18,-1,@jobid)
		GOTO err
        END
	
	IF (@oldstatus&0x80000000  = 0)
	BEGIN
		EXEC @rc = dbo.UpdateJobCountEx @jobid,1	 
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('msChangeJobStatusEx (jobid %d):IF (@oldstatus&0x80000000=0) failed to set Job.Status from 0x%x to 0x%x',18,-1,@jobid,@oldstatus,@newstatus)
			GOTO err
		END
	END
	goto done
END

IF ((@oldstatus & 0xFF = 1) AND (@newstatus & 0xFF = 1) AND ((@oldstatus&0x00000600) <> @running_detail))
BEGIN
  UPDATE dbo.Job
    SET Status = (@oldstatus & 0xDFFFF900 | @newstatus | @running_detail),
	LastRunTime = @now
    WHERE JobID = @jobid
	IF (@@ERROR<>0)
	BEGIN
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('msChangeJobStatusEx (jobid %d):(IF ((@oldstatus & 0xFF = 1) AND (@newstatus ...) failed to set Job.Status from 0x%x to 0x%x',18,-1,@jobid,@oldstatus,@newstatus)
		GOTO err
        END
	Update dbo.Job SET LastRunTime = @now WHERE JobID = (SELECT MasterJobID FROM dbo.Job WHERE JobID = @jobid)
	IF (@@ERROR<>0) 
        BEGIN 
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('msChangeJobStatusEx (jobid %d): Failed to update MasterJob LastRunTime',18,-1,@jobid)
		GOTO err
        END
	
	
        
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	goto done
END

IF ((@oldstatus&0xFF = 0 OR @oldstatus&0xFF = 4) AND @newstatus=2)
BEGIN
  UPDATE dbo.Job 
    SET Status = (@oldstatus & 0xDFFFF900 | @newstatus) 
    WHERE JobID = @jobid
	IF (@@ERROR<>0)
	BEGIN
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('msChangeJobStatusEx (jobid %d):(IF ((@oldstatus&0xFF = 0 OR @oldstatus&0xFF = 4...) failed to set Job.Status from 0x%x to 0x%x',18,-1,@jobid,@oldstatus,@newstatus)
		GOTO err
	END
	goto done
END

IF ((@oldstatus&0xFF = 1 OR @oldstatus&0xFF = 8) AND @newstatus = 4)
BEGIN
  UPDATE dbo.Job
    SET Status = (@oldstatus & 0xDFFFF900 | @newstatus),
		PauseUserID = ISNULL(PauseUserID,SUSER_SID()),
		PauseTime = @now,
		MCPauseTime =CASE WHEN @stoptime = 0 THEN @now ELSE @stoptime END
    WHERE JobID = @jobid   
	IF (@@ERROR<>0) 
	BEGIN
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('msChangeJobStatusEx (jobid %d):(IF ((@oldstatus&0xFF = 1 OR @oldstatus&0xFF...) failed to set Job.Status from 0x%x to 0x%x',18,-1,@jobid,@oldstatus,@newstatus)
		GOTO err
	END
	IF (@oldstatus&0x800000FF  = 1 ) 
	BEGIN	
		EXEC @rc = dbo.UpdateJobCountEx @jobid, -1	 
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('msChangeJobStatusEx (jobid %d):(IF (@oldstatus&0x800000FF...) failed to set Job.Status from 0x%x to 0x%x',18,-1,@jobid,@oldstatus,@newstatus)
 			GOTO err
		END
	END
	IF (@oldstatus&0x100=0x100 OR (@delaction=0 AND @oldstatus&0x80000000<>0)) 
	BEGIN
		IF EXISTS(SELECT 1 FROM dbo.Job WHERE JobID = @jobid AND KSName LIKE '[0-9]%' AND KSName LIKE '%:%')
		BEGIN
			EXEC @rc = dbo.DeleteJob @jobid,NULL,NULL,1 
		END
		ELSE
		BEGIN
			EXEC @rc = dbo.DeleteJob @jobid 
			IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
			BEGIN
		      		IF (@batch=0 OR @nq_debug=1)
					RAISERROR('msChangeJobStatusEx (jobid %d):(EXEC @rc = dbo.DeleteJob @jobid) failed to set Job.Status from 0x%x to 0x%x',18,-1,@jobid,@oldstatus,@newstatus)
	         		GOTO err
	        	END
		END
	END
	goto done
END

IF (@oldstatus & 0xFF = 8 AND @newstatus & 0xFF = 1)
BEGIN
	
	
	UPDATE dbo.Job 
		SET Status = CASE WHEN @running_detail=0 THEN (@oldstatus & 0xCFFFFF00 | @newstatus) ELSE (@oldstatus & 0xCFFFF900 | @newstatus|@running_detail) END
		WHERE JobID = @jobid
	IF (@@ERROR<>0) 
	BEGIN
     		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('msChangeJobStatusEx (jobid %d):(IF (@oldstatus & 0xFF = 8...) failed to set Job.Status from 0x%x to 0x%x',18,-1,@jobid,@oldstatus,@newstatus)
       		GOTO err
        END
	
	IF (@oldstatus&0x80000000  = 0)
	BEGIN
		EXEC @rc = dbo.UpdateJobCountEx @jobid,1		
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			    	IF (@batch=0 OR @nq_debug=1)
				RAISERROR('msChangeJobStatusEx (jobid %d):(IF (@oldstatus&0x80000000=0) failed to set Job.Status from 0x%x to 0x%x',18,-1,@jobid,@oldstatus,@newstatus)
		 	   	GOTO err
		END
	END
	goto done
END
 
IF ((@oldstatus&0xFF<=8 OR @oldstatus&0xFF=64 OR @oldstatus&0xFF=128) AND @newstatus=128)
BEGIN
  UPDATE dbo.Job
    SET Status = (@oldstatus & 0xDFFFF900 | @newstatus),
	PauseUserID = ISNULL(PauseUserID,SUSER_SID()),
        PauseTime=@now,
	MCPauseTime =CASE WHEN @stoptime = 0 THEN @now ELSE @stoptime END
    WHERE JobID = @jobid
	IF (@@ERROR<>0) 
	BEGIN
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('msChangeJobStatusEx (jobid %d):(IF ((@oldstatus&0xFF<=8 OR...1) failed to set Job.Status from 0x%x to 0x%x',18,-1,@jobid,@oldstatus,@newstatus)
		GOTO err
        END
	IF (@oldstatus&0x800000FF  = 1 ) 
	BEGIN
		EXEC @rc = dbo.UpdateJobCountEx @jobid, -1
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('msChangeJobStatusEx (jobid %d):(IF ((@oldstatus&0xFF<=8 OR...2) failed to set Job.Status from 0x%x to 0x%x',18,-1,@jobid,@oldstatus,@newstatus)
			GOTO err
        	END
	END
	IF (@oldstatus&0x100=0x100 OR (@delaction=0 AND @oldstatus&0x80000000<>0)) 
	BEGIN
		EXEC @rc = dbo.DeleteJob @jobid
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('msChangeJobStatusEx (jobid %d):(IF ((@oldstatus&0xFF<=8 OR...3) failed to set Job.Status from 0x%x to 0x%x',18,-1,@jobid,@oldstatus,@newstatus)
			GOTO err
        	END
	END
	goto done
END

IF (@oldstatus&0xFF=2 AND @newstatus=4)
BEGIN
  UPDATE dbo.Job
    SET Status = (@oldstatus & 0xDFFFF900 | @newstatus),
	    PauseUserID = ISNULL(PauseUserID,SUSER_SID()),
        LastRunTime = @now-2,  
	PauseTime = @now,
	MCPauseTime =CASE WHEN @stoptime = 0 THEN @now ELSE @stoptime END

    WHERE JobID = @jobid
	IF (@@ERROR<>0)
        BEGIN
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('msChangeJobStatusEx (jobid %d):(IF (@oldstatus&0xFF=2 AND @newstatus=4)) failed to set Job.Status from 0x%x to 0x%x',18,-1,@jobid,@oldstatus,@newstatus)
		GOTO err
        END
	Update dbo.Job SET LastRunTime = @now-2, PauseTime = @now WHERE JobID = (SELECT MasterJobID FROM dbo.Job WHERE JobID = @jobid)
	IF (@@ERROR<>0) 
        BEGIN 
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('msChangeJobStatusEx (jobid %d): Failed to update MasterJob LastRunTime',18,-1,@jobid)
		GOTO err
        END
	
	
	IF (@oldstatus&0x100=0x100 OR (@delaction=0 AND @oldstatus&0x80000000<>0)) 
	BEGIN
		EXEC @rc = dbo.DeleteJob @jobid
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	        BEGIN
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('msChangeJobStatusEx (jobid %d):(IF (@oldstatus&0x100=0x100 OR...) failed to set Job.Status from 0x%x to 0x%x',18,-1,@jobid,@oldstatus,@newstatus)
			GOTO err
        	END
	END
	goto done
END 

IF (@nq_debug = 1)
BEGIN
	EXEC dbo.verifyJob @jobid, 'msChangeJobStatusEx'
	IF (@@trancount = 0) 
	BEGIN
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
END

COMMIT TRANSACTION msChangeJobStatusEx
IF (@batch=0 OR @nq_debug=1)
	RAISERROR('msChangeJobStatusEx (jobid %d): INFORMATIONAL: invalid state transition: status 0x%x cannot be changed to new status 0x%x',18,-1,@jobid,@oldstatus,@newstatus)
exec master..nqp_sp_error @pidx

RETURN 0
err:
	ROLLBACK TRANSACTION msChangeJobStatusEx
	COMMIT TRANSACTION msChangeJobStatusEx
	exec master..nqp_sp_error @pidx
	RETURN -1
done:
	IF (@nq_debug = 1)
	BEGIN
		EXEC dbo.verifyJob @jobid, 'msChangeJobStatusEx'
		IF (@@trancount = 0) 
		BEGIN
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
	END
	COMMIT TRANSACTION msChangeJobStatusEx



	Declare @MasterJobID  int
	Select @MasterJobID = MasterJobID From dbo.Job Where JobID =@jobid
	if (@MasterJobID is NOT NULL)
	begin
		EXEC @rc =UpdateMasterJobStatus @MasterJobID
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)	        
			IF (@batch=0 OR @nq_debug=1)
			BEGIN
				RAISERROR('msChangeJobStatusEx (jobid %d):failed to set Job.Status for master job %d',18,-1,@jobid, @MasterJobID)
				exec master..nqp_sp_error @pidx
				RETURN -1
		 	END
	end
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0



GO


