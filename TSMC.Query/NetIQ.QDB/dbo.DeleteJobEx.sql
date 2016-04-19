IF OBJECT_ID ( 'dbo.DeleteJobEx', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteJobEx]
GO


CREATE PROCEDURE [dbo].[DeleteJobEx]
	@jobid int,
	@sql_logon_type int = 0,
	@batch int = 1,
	@mpjob int = 0
WITH ENCRYPTION
AS
DECLARE @rc int
DECLARE @machineobjid int,  @pidx int, @stime int, @mt int, @pur_evt int, @pur_dat int
DECLARE @f_status int, @status int, @val int, @isDep int,
	@parentjobid int, @j int, @ksname varchar(256), @masterjobid int
DECLARE @c1min int, @c1max int, @c2min int, @c2max int, @c3min int, @c3max int, @c4min int, @c4max int
DECLARE @parent_job_id int
DECLARE @jstatus int

exec master..nq_time @mt output
exec master..nqp_sp_try 'DeleteJobEx', @pidx output, @stime output



CREATE TABLE #TextPtIDs (TextPointerID int)
IF (@@ERROR <> 0)
BEGIN
 RAISERROR('DeleteJobEx: Failed on creation of #TextPtIDs temp table', 18, -1)
 RETURN -1
END

CREATE TABLE #TextPtIDsFinal (TextPointerID int)
IF (@@ERROR <> 0)
BEGIN
 RAISERROR('DeleteJobEx: Failed on creation of #TextPtIDsFinal temp table', 18, -1)
 RETURN -1
END


SELECT @parent_job_id = ParentJobID FROM dbo.Job WHERE JobID = @jobid
IF (@@ERROR <> 0)
BEGIN
 RAISERROR('DeleteJobEx: Error while retrieveing ParentJobID from dbo.Job for JobID = %d', 18, -1, @jobid)
 RETURN -1
END
IF(@parent_job_id IS NULL) 
BEGIN


  INSERT INTO #TextPtIDs SELECT DataSourceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @jobid)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting DataSourceXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT DataSourceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @jobid)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting DataSourceXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END


  INSERT INTO #TextPtIDs SELECT ParameterXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @jobid) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting ParameterXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT ParameterXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @jobid) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting ParameterXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END


  INSERT INTO #TextPtIDs SELECT ScheduleXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @jobid)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting ScheduleXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT ScheduleXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @jobid)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting ScheduleXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END


  INSERT INTO #TextPtIDs SELECT AdvanceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @jobid) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting AdvanceXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT AdvanceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @jobid) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting AdvanceXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END


  INSERT INTO #TextPtIDs SELECT ActionDefXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @jobid)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting ActionDefXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT ActionDefXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @jobid)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting ActionDefXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END


  INSERT INTO #TextPtIDs SELECT PrivateObjListXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @jobid) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting PrivateObjListXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT PrivateObjListXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @jobid) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting PrivateObjListXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END

END
ELSE
BEGIN


  INSERT INTO #TextPtIDs SELECT DataSourceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @parent_job_id)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting DataSourceXMLPt in #TextPtIDs for parent jobid', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT DataSourceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @parent_job_id)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting DataSourceXMLPt in #TextPtIDs for parent jobid', 18, -1)
    RETURN -1
  END


  INSERT INTO #TextPtIDs SELECT ParameterXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @parent_job_id) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting ParameterXMLPt in #TextPtIDs for parent jobid', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT ParameterXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @parent_job_id) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting ParameterXMLPt in #TextPtIDs for parent jobid', 18, -1)
    RETURN -1
  END


  INSERT INTO #TextPtIDs SELECT ScheduleXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @parent_job_id)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting ScheduleXMLPt in #TextPtIDs for parent jobid', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT ScheduleXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @parent_job_id)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting ScheduleXMLPt in #TextPtIDs for parent jobid', 18, -1)
    RETURN -1
  END


  INSERT INTO #TextPtIDs SELECT AdvanceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @parent_job_id) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting AdvanceXMLPt in #TextPtIDs for parent jobid', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT AdvanceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @parent_job_id) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting AdvanceXMLPt in #TextPtIDs for parent jobid', 18, -1)
    RETURN -1
  END


  INSERT INTO #TextPtIDs SELECT ActionDefXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @parent_job_id)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting ActionDefXMLPt in #TextPtIDs for parent jobid', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT ActionDefXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @parent_job_id)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting ActionDefXMLPt in #TextPtIDs for parent jobid', 18, -1)
    RETURN -1
  END


  INSERT INTO #TextPtIDs SELECT PrivateObjListXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @parent_job_id) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting PrivateObjListXMLPt in #TextPtIDs for parent jobid', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT PrivateObjListXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @parent_job_id) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting PrivateObjListXMLPt in #TextPtIDs for parent jobid', 18, -1)
    RETURN -1
  END

END






DECLARE @w_status int
SELECT  @w_status = Status FROM dbo.Job WHERE JobID = @jobid
IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('DeleteJobEx: Error while retrieveing Status from dbo.Job for JobID = %d', 18, -1, @jobid)
	RETURN -1
END
IF (@w_status & 0x40000000 = 0x40000000) 
BEGIN	
	exec master..nqp_sp_error @pidx
	RAISERROR('DeleteJobEx: JobID = %d is a job started by a MonitoringPolicy.  Delete the MemberKS or remove the MonitoringPolicy!', 18, -1, @jobid)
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






exec @rc = dbo.nqListUserRole
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('DeleteJobEx: nqListUserRole err. jobid %d',18,-1, @jobid)
	RETURN -1023
END


IF EXISTS(SELECT * FROM dbo.SExRight S, dbo.SUserRole R WHERE S.RoleID = R.RoleID AND MachineObjID = @machineobjid AND RightID = 1003 AND UserName=USER_NAME())
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('DeleteJobEx: User does not have the right to delete Job on the machine with machineobjid equal to %d.', 18, -1, @machineobjid)
	RETURN -1023
END
IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('DeleteJobEx: fail EXISTS(SELECT * FROM dbo.SExRight S, dbo.SUserRole R WHERE S.RoleID = R.RoleID AND MachineObjID = @machineobjid AND RightID = 1003 AND UserName=USER_NAME()); machineobjid = %d.', 18, -1, @machineobjid)
	RETURN -1
END



SELECT @masterjobid= MasterJobID
       FROM dbo.Job WITH (NOLOCK) WHERE JobID = @jobid 
IF @masterjobid IS NOT NULL
BEGIN
	Set @isDep=1


	
	IF  ((  Select count(*) From dbo.Job WITH (NOLOCK) Where MasterJobID=@masterjobid And Status & 0x08000000 <>0x08000000) <=1) 
	
		IF EXISTS(SElect * from dbo.Job WITH (NOLOCK) Where JobID =@masterjobid And Status & 0x08000000 <>0x08000000)
		Begin
		
			Update dbo.Job Set Status = Status | 0x08000000 Where JobID = @masterjobid
			Select 
			@masterjobid=NULL, @isDep =0


		End
END
ELSE	Set @isDep=0

BEGIN TRANSACTION DeleteJobEx
SAVE TRANSACTION  DeleteJobEx
SELECT @rc=0 FROM dbo.Job WITH (TABLOCKX) 
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION DeleteJobEx
	COMMIT TRANSACTION DeleteJobEx
	IF (@batch=0 OR @nq_debug=1)
	     RAISERROR('DeleteJobEx: Error occurred when obtaining TABLOCKX in Job table', 18, -1)
	exec master..nqp_sp_error @pidx
	RETURN -1
END
SELECT @machineobjid=MachineObjID, @f_status=Status&0xFF, @status=Status, @ksname=KSName, @parentjobid=ParentJobID
       FROM dbo.Job WHERE JobID = @jobid AND Status&0x08000000=0
IF ((@@ROWCOUNT<>1) OR (@@ERROR<>0))
BEGIN
	ROLLBACK TRANSACTION DeleteJobEx
	COMMIT TRANSACTION DeleteJobEx
	IF (@batch=0 OR @nq_debug=1)
 	     RAISERROR('DeleteJobEx: invalid jobid %d',18,-1,@jobid)
	exec master..nqp_sp_error @pidx
	RETURN -1   
END

IF (@isDep=0)
	SELECT @masterjobid= JobID
	 FROM dbo.Job WHERE JobID = @jobid AND Status&0x00004000=0x00004000


IF (@f_status=0 OR @f_status=4 OR @f_status=0x10 OR @f_status=0x40 OR @f_status=0x80)
BEGIN 
	IF (@parentjobid IS NOT NULL)
	BEGIN
		EXEC @rc = dbo.del_childjob @jobid, @batch
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			ROLLBACK TRANSACTION DeleteJobEx
			COMMIT TRANSACTION DeleteJobEx
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('DeleteJobEx: failed to delete the child job %d',18,-1,@jobid)
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
		
		IF (@masterjobid is NOT NULL And @isDep =0)
		Begin 
			DECLARE UJobCount_Cursor CURSOR For
			SELECT JobID FROM dbo.Job WHERE MasterJobID=@jobid AND Status&0x08000000=0
			open UJobCount_Cursor
			IF (@@ERROR <> 0)
			BEGIN 
				deallocate UJobCount_Cursor
				ROLLBACK TRANSACTION DeleteJobEx
				COMMIT TRANSACTION DeleteJobEx
				IF (@batch=0 OR @nq_debug=1)
					RAISERROR('DeleteJobEx: error open UJobCount_Cursor parent jobid %d',18,-1,@jobid)
				exec master..nqp_sp_error @pidx
				RETURN -1
			END
			FETCH NEXT FROM UJobCount_Cursor INTO @j
			IF (@@ERROR <> 0)
			BEGIN 
				deallocate UJobCount_Cursor
				ROLLBACK TRANSACTION DeleteJobEx
				COMMIT TRANSACTION DeleteJobEx
				IF (@batch=0 OR @nq_debug=1)
					RAISERROR('DeleteJobEx: error Fetch next from UJobCount_Cursor parent jobid %d',18,-1,@jobid)
				exec master..nqp_sp_error @pidx
				RETURN -1
			END
			WHILE (@@FETCH_STATUS = 0)
			BEGIN
				
				EXEC @rc = dbo.del_childjob @j, @batch
				IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
				BEGIN 
					deallocate UJobCount_Cursor       
					ROLLBACK TRANSACTION DeleteJobEx
					COMMIT TRANSACTION DeleteJobEx
					IF (@batch=0 OR @nq_debug=1)
						RAISERROR('DeleteJobEx: failed to delete the dependent child job %d',18,-1,@j)
					exec master..nqp_sp_error @pidx
					RETURN -1
				END
				FETCH NEXT FROM UJobCount_Cursor INTO @j
				IF (@@ERROR <> 0)
				BEGIN 
					deallocate UJobCount_Cursor       
					ROLLBACK TRANSACTION DeleteJobEx
					COMMIT TRANSACTION DeleteJobEx
					IF (@batch=0 OR @nq_debug=1)
						RAISERROR('DeleteJobEx: error (While) FETCH NEXT FROM UJobCount_Cursor INTO @j parent jobid %d',18,-1,@jobid)
					exec master..nqp_sp_error @pidx
					RETURN -1
				END 
			END
			close UJobCount_Cursor       
			deallocate UJobCount_Cursor
			IF (@@ERROR <> 0)
			BEGIN 
				ROLLBACK TRANSACTION DeleteJobEx
				COMMIT TRANSACTION DeleteJobEx
				IF (@batch=0 OR @nq_debug=1)
					RAISERROR('DeleteJobEx: error deallocate UJobCount_Cursor master jobid %d',18,-1,@jobid)
				exec master..nqp_sp_error @pidx
				RETURN -1
			END       
		End
	END
	ELSE
	BEGIN 
		EXEC @rc = dbo.del_parentjob @jobid, @batch
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			ROLLBACK TRANSACTION DeleteJobEx
			COMMIT TRANSACTION DeleteJobEx
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('DeleteJobEx: failed to delete the parent job %d',18,-1,@jobid)
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
	END 
END
ELSE 
BEGIN
	IF (@sql_logon_type <> 2) 
	BEGIN 
		
		IF (@status&0x080000FF=1)
		BEGIN
			ROLLBACK TRANSACTION DeleteJobEx
			COMMIT TRANSACTION   DeleteJobEx
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('DeleteJobEx: one can not delete running job %d',18,-1,@jobid)
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
		
		IF (@parentjobid IS NOT NULL)
		BEGIN
			
			IF (@status&0x080000FF=1 )
			BEGIN
				EXEC @rc = dbo.UpdateJobCountEx @jobid,-1,@batch
				IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
				BEGIN
					ROLLBACK TRANSACTION DeleteJobEx
					COMMIT TRANSACTION DeleteJobEx
					IF (@batch=0 OR @nq_debug=1)
						RAISERROR('DeleteJobEx: error dbo.UpdateJobCountEx @jobid,-1,@batch; job %d',18,-1,@jobid)
					exec master..nqp_sp_error @pidx
					RETURN -1  
				END
			END
			
			IF (@masterjobid is NOT NULL And @isDep=0)
			Begin 
				DECLARE UJobCount_Cursor CURSOR For
				SELECT JobID FROM dbo.Job WHERE MasterJobID=@jobid AND Status&0x08000000=0
				open UJobCount_Cursor
				IF (@@ERROR <> 0)
				BEGIN 
					deallocate UJobCount_Cursor
					ROLLBACK TRANSACTION DeleteJobEx
					COMMIT TRANSACTION DeleteJobEx
					IF (@batch=0 OR @nq_debug=1)
						RAISERROR('DeleteJobEx: error open UJobCount_Cursor parent jobid %d',18,-1,@jobid)
					exec master..nqp_sp_error @pidx
					RETURN -1
				END
				FETCH NEXT FROM UJobCount_Cursor INTO @j
				IF (@@ERROR <> 0)
				BEGIN 
					deallocate UJobCount_Cursor
					ROLLBACK TRANSACTION DeleteJobEx
					COMMIT TRANSACTION DeleteJobEx
					IF (@batch=0 OR @nq_debug=1)
						RAISERROR('DeleteJobEx: error Fetch next from UJobCount_Cursor parent jobid %d',18,-1,@jobid)
					exec master..nqp_sp_error @pidx
					RETURN -1
				END
				WHILE (@@FETCH_STATUS = 0)
				BEGIN
					
					EXEC @rc = dbo.UpdateJobCountEx @j,-1,@batch
					IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
					BEGIN 
						deallocate UJobCount_Cursor       
						ROLLBACK TRANSACTION DeleteJobEx
						COMMIT TRANSACTION DeleteJobEx
						IF (@batch=0 OR @nq_debug=1)
							RAISERROR('DeleteJobEx: error dbo.UpdateJobCountEx @j,-1,@batch jobid %d',18,-1,@j)
						exec master..nqp_sp_error @pidx
						RETURN -1
					END					
					
					EXEC @rc = dbo.del_childjob @j, @batch
					IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
					BEGIN 
						deallocate UJobCount_Cursor       
						ROLLBACK TRANSACTION DeleteJobEx
						COMMIT TRANSACTION DeleteJobEx
						IF (@batch=0 OR @nq_debug=1)
							RAISERROR('DeleteJobEx: failed to delete the dependent child job %d',18,-1,@j)
						exec master..nqp_sp_error @pidx
						RETURN -1
					END
					FETCH NEXT FROM UJobCount_Cursor INTO @j
					IF (@@ERROR <> 0)
					BEGIN 
						deallocate UJobCount_Cursor       
						ROLLBACK TRANSACTION DeleteJobEx
						COMMIT TRANSACTION DeleteJobEx
						IF (@batch=0 OR @nq_debug=1)
							RAISERROR('DeleteJobEx: error (While) FETCH NEXT FROM UJobCount_Cursor INTO @j parent jobid %d',18,-1,@jobid)
						exec master..nqp_sp_error @pidx
						RETURN -1
					END 
				END
				close UJobCount_Cursor       
				deallocate UJobCount_Cursor
				IF (@@ERROR <> 0)
				BEGIN 
					ROLLBACK TRANSACTION DeleteJobEx
					COMMIT TRANSACTION DeleteJobEx
					IF (@batch=0 OR @nq_debug=1)
						RAISERROR('DeleteJobEx: error deallocate UJobCount_Cursor parent jobid %d',18,-1,@jobid)
					exec master..nqp_sp_error @pidx
					RETURN -1
				END       
			End
			EXEC @rc = dbo.del_childjob @jobid, @batch
			IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
			BEGIN 
				ROLLBACK TRANSACTION DeleteJobEx
				COMMIT TRANSACTION DeleteJobEx
				IF (@batch=0 OR @nq_debug=1)
					RAISERROR('DeleteJobEx: failed to delete the child job %d',18,-1,@jobid)
				exec master..nqp_sp_error @pidx
				RETURN -1
			END
		END
		ELSE
		BEGIN
			
			
			DECLARE UJobCount_Cursor CURSOR For
			SELECT JobID FROM dbo.Job WHERE ParentJobID=@jobid AND Status&0x08000001=1
			open UJobCount_Cursor
			IF (@@ERROR <> 0)
			BEGIN 
				deallocate UJobCount_Cursor
				ROLLBACK TRANSACTION DeleteJobEx
				COMMIT TRANSACTION DeleteJobEx
				IF (@batch=0 OR @nq_debug=1)
					RAISERROR('DeleteJobEx: error open UJobCount_Cursor parent jobid %d',18,-1,@jobid)
				exec master..nqp_sp_error @pidx
				RETURN -1
			END
			FETCH NEXT FROM UJobCount_Cursor INTO @j
			IF (@@ERROR <> 0)
			BEGIN 
				deallocate UJobCount_Cursor
				ROLLBACK TRANSACTION DeleteJobEx
				COMMIT TRANSACTION DeleteJobEx
				IF (@batch=0 OR @nq_debug=1)
					RAISERROR('DeleteJobEx: error Fetch next from UJobCount_Cursor parent jobid %d',18,-1,@jobid)
				exec master..nqp_sp_error @pidx
				RETURN -1
			END
			WHILE (@@FETCH_STATUS = 0)
			BEGIN
				
				EXEC @rc = dbo.UpdateJobCountEx @j,-1,@batch
				IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
				BEGIN 
					deallocate UJobCount_Cursor       
					ROLLBACK TRANSACTION DeleteJobEx
					COMMIT TRANSACTION DeleteJobEx
					IF (@batch=0 OR @nq_debug=1)
						RAISERROR('DeleteJobEx: error dbo.UpdateJobCountEx @j,-1,@batch jobid %d',18,-1,@j)
					exec master..nqp_sp_error @pidx
					RETURN -1
				END
				FETCH NEXT FROM UJobCount_Cursor INTO @j
				IF (@@ERROR <> 0)
				BEGIN 
					deallocate UJobCount_Cursor       
					ROLLBACK TRANSACTION DeleteJobEx
					COMMIT TRANSACTION DeleteJobEx
					IF (@batch=0 OR @nq_debug=1)
						RAISERROR('DeleteJobEx: error (While) FETCH NEXT FROM UJobCount_Cursor INTO @j parent jobid %d',18,-1,@jobid)
					exec master..nqp_sp_error @pidx
					RETURN -1
				END 
			END
			close UJobCount_Cursor       
			deallocate UJobCount_Cursor
			IF (@@ERROR <> 0)
			BEGIN 
				ROLLBACK TRANSACTION DeleteJobEx
				COMMIT TRANSACTION DeleteJobEx
				IF (@batch=0 OR @nq_debug=1)
					RAISERROR('DeleteJobEx: error deallocate UJobCount_Cursor parent jobid %d',18,-1,@jobid)
				exec master..nqp_sp_error @pidx
				RETURN -1
			END       
			EXEC @rc = dbo.del_parentjob @jobid, @batch
			IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
			BEGIN
				ROLLBACK TRANSACTION DeleteJobEx
				COMMIT TRANSACTION DeleteJobEx
				IF (@batch=0 OR @nq_debug=1)
					RAISERROR('DeleteJobEx: failed to delete a parent job %d',18,-1,@jobid)
				exec master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
	ELSE
	BEGIN

	 
select 'update dep  job' , @jobid, 'with deleted pending'
		UPDATE dbo.Job SET Status=(Status|0x100) WHERE JobID=@jobid OR MasterJobID = @jobid
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION DeleteJobEx
			COMMIT TRANSACTION DeleteJobEx
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('DeleteJobEx: failed to mark the deletion bit for jobid %d', 18, -1, @jobid)
			exec master..nqp_sp_error @pidx
			RETURN -1 	
		END
		
		EXEC @rc = dbo.GetGlobalPref 67 , @pur_evt output
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			ROLLBACK TRANSACTION DeleteJobEx
			COMMIT TRANSACTION DeleteJobEx
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('DeleteJobEx: error dbo.GetGlobalPref 67 jobid %d', 18, -1, @jobid)
			exec master..nqp_sp_error @pidx
			RETURN -1 	
		END
		IF (@pur_evt = 1)
		BEGIN
			Declare @tmpjevtcount int
			CREATE TABLE #tmpjevt(JobID int, EventID int, ObjID int, IsChild int, Severity int, Occurrence int)
			INSERT #tmpjevt
				SELECT JobID, EventID, ObjID, 'IsChild'= case when ParentEventID IS NULL THEN 0 ELSE 1 END, 
				Severity, Occurrence
				FROM dbo.Event WITH (NOLOCK) WHERE JobID = @jobid AND Status&0x80000000=0
		        SELECT @tmpjevtcount = @@rowcount
			
			IF (@parentjobid IS NULL)	
				INSERT #tmpjevt
					SELECT J.JobID, E.EventID, E.ObjID, 'IsChild'=1, E.Severity, E.Occurrence
					FROM dbo.Job J WITH (NOLOCK), dbo.Event E WITH (NOLOCK) WHERE J.ParentJobID = @jobid AND J.JobID=E.JobID AND J.Status&0x08000000=0 AND E.Status&0x80000000=0
			ELSE
			   if (@masterjobid is NOT NULL AND @isDep=0)
				INSERT #tmpjevt
					SELECT J.JobID, E.EventID, E.ObjID, 'IsChild'=1, E.Severity, E.Occurrence
					FROM dbo.Job J WITH (NOLOCK), dbo.Event E WITH (NOLOCK) WHERE J.MasterJobID = @jobid AND J.JobID=E.JobID AND J.Status&0x08000000=0 AND E.Status&0x80000000=0

				
			
			IF (@tmpjevtcount)>0
			BEGIN
				 
				UPDATE dbo.Event
					SET ModificationTime = @mt, 
					Status=Status|0x80000000  
					FROM #tmpjevt
					WHERE #tmpjevt.EventID = dbo.Event.EventID
				IF (@@ERROR <> 0)
				BEGIN
					ROLLBACK TRANSACTION DeleteJobEx
					COMMIT TRANSACTION DeleteJobEx
					IF (@batch=0 OR @nq_debug=1)
						RAISERROR('DeleteJobEx: failed to delete event with jobid %d', 18, -1, @jobid) 
					exec master..nqp_sp_error @pidx
					RETURN -1
				END

				DELETE dbo.EventDetail 
					FROM #tmpjevt
					WHERE #tmpjevt.EventID = dbo.EventDetail.EventID
				IF (@@ERROR <> 0)
				BEGIN
					ROLLBACK TRANSACTION DeleteJobEx
					COMMIT TRANSACTION DeleteJobEx
					IF (@batch=0 OR @nq_debug=1)
						RAISERROR('DeleteJobEx : failed to delete EventDetail with jobid %d', 18, -1, @jobid) 
					exec master..nqp_sp_error @pidx
					RETURN -1
				END
				
				EXEC @rc = dbo.GetGlobalSeverity @c1min out,@c1max out, @c2min out, @c2max out, @c3min out,@c3max out, @c4min out, @c4max out
				IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
				BEGIN
					ROLLBACK TRANSACTION DeleteJobEx
					COMMIT TRANSACTION DeleteJobEx
					IF (@batch=0 OR @nq_debug=1)
						RAISERROR('DeleteJobEx: failed to get all severity level preferences, jobid: %d',18,-1, @jobid)
					exec master..nqp_sp_error @pidx
					RETURN -1
				END
				UPDATE dbo.Object
					SET C1EventCount = CASE WHEN C1EventCount - R.C1Event > 0 THEN C1EventCount - R.C1Event ELSE 0 END,
					C2EventCount = CASE WHEN C2EventCount - R.C2Event > 0 THEN C2EventCount - R.C2Event ELSE 0 END,
					C3EventCount = CASE WHEN C3EventCount - R.C3Event > 0 THEN C3EventCount - R.C3Event ELSE 0 END,
					C4EventCount = CASE WHEN C4EventCount - R.C4Event > 0 THEN C4EventCount - R.C4Event ELSE 0 END 
					FROM (SELECT ObjID, 
					SUM(CASE WHEN Severity BETWEEN @c1min AND @c1max THEN Occurrence ELSE 0 END),
					SUM(CASE WHEN Severity BETWEEN @c2min AND @c2max THEN Occurrence ELSE 0 END),
					SUM(CASE WHEN Severity BETWEEN @c3min AND @c3max THEN Occurrence ELSE 0 END),
					SUM(CASE WHEN Severity BETWEEN @c4min AND @c4max THEN Occurrence ELSE 0 END)
					FROM #tmpjevt WHERE IsChild = 1
					GROUP by ObjID)
					AS R(ObjID, C1Event, C2Event, C3Event, C4Event)
					WHERE dbo.Object.ObjID = R.ObjID
				IF (@@ERROR <> 0)
				BEGIN
					ROLLBACK TRANSACTION DeleteJobEx
					COMMIT TRANSACTION DeleteJobEx
					IF (@batch=0 OR @nq_debug=1)
						RAISERROR('DeleteJobEx: failed to update EventCount of Object, jobid %d',18,-1, @jobid)
					exec master..nqp_sp_error @pidx
					RETURN -1
				END
			END 
		END 
		
		EXEC @rc = dbo.GetGlobalPref 68 , @pur_dat output
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			ROLLBACK TRANSACTION DeleteJobEx
			COMMIT TRANSACTION DeleteJobEx
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('DeleteJobEx: error dbo.GetGlobalPref 68 jobid %d', 18, -1, @jobid)
			exec master..nqp_sp_error @pidx
			RETURN -1 	
		END
		IF (@pur_dat = 1)
		BEGIN
			CREATE TABLE #tmpjdat(JobID int, DataID int)
			INSERT #tmpjdat(JobID, DataID) SELECT JobID, DataID
				FROM dbo.DataHeader WITH (NOLOCK) WHERE JobID = @jobid
			
			IF (@parentjobid IS NULL)
				INSERT #tmpjdat(JobID, DataID) SELECT J.JobID, DataID
					FROM dbo.Job J WITH (NOLOCK),dbo.DataHeader D WITH (NOLOCK) 
					WHERE J.ParentJobID = @jobid AND J.JobID = D.JobID AND J.Status&0x08000000=0
			ELSE 
			   if (@masterjobid is NOT NULL AND @isDep=0)
				INSERT #tmpjdat(JobID, DataID) SELECT J.JobID, DataID
					FROM dbo.Job J WITH (NOLOCK),dbo.DataHeader D WITH (NOLOCK) 
					WHERE J.MasterJobID = @jobid AND J.JobID = D.JobID AND J.Status&0x08000000=0
				
			
			IF (SELECT COUNT(*) FROM #tmpjdat)>0
			BEGIN
				DELETE dbo.DataLogon 
					FROM #tmpjdat
					WHERE #tmpjdat.DataID = dbo.DataLogon.DataID
				IF (@@ERROR <> 0)
				BEGIN
					ROLLBACK TRANSACTION DeleteJobEx
					COMMIT TRANSACTION DeleteJobEx
					IF (@batch=0 OR @nq_debug=1)
						RAISERROR('DeleteJobEx: failed to delete DataLogon associated with jobid %d',18,-1, @jobid)
					exec master..nqp_sp_error @pidx
					RETURN -1
				END
				UPDATE dbo.DataHeader 
				SET dbo.DataHeader.Status = dbo.DataHeader.Status | 0x08000000,
				    dbo.DataHeader.StreamID = CASE WHEN dbo.DataHeader.StreamID > 900000000 THEN dbo.DataHeader.StreamID ELSE dbo.DataHeader.StreamID + @mt END
					FROM #tmpjdat
					WHERE #tmpjdat.DataID = dbo.DataHeader.DataID
				IF (@@ERROR <> 0)
				BEGIN
					ROLLBACK TRANSACTION DeleteJobEx
					COMMIT TRANSACTION DeleteJobEx
					IF (@batch=0 OR @nq_debug=1)
						RAISERROR('DeleteJobEx: failed to delete DataHeader associated with jobid %d',18,-1, @jobid)
					exec master..nqp_sp_error @pidx
					RETURN -1
				END
				UPDATE dbo.modtime
				  	SET del=CASE WHEN @mt>del THEN @mt ELSE del END
				  	WHERE tabid=4 
				IF (@@ERROR <> 0)
				BEGIN
				  	ROLLBACK TRANSACTION DeleteJobEx
					COMMIT TRANSACTION DeleteJobEx
					IF (@batch=0 OR @nq_debug=1)
				    		RAISERROR('DeleteJobEx: fail to update moditme for TABID_DATAHEADER',18,-1)
				  	exec master..nqp_sp_error @pidx
				  	RETURN -1 
				END
				INSERT dbo.DataHeaderDeleted (DataID, JobID, MCMachineObjID, StreamID, StreamName, ModificationTime)
				  	SELECT A.DataID, A.JobID, A.MCMachineObjID, A.StreamID, A.StreamName, @mt
				  	FROM dbo.DataHeader A, #tmpjdat B
					WHERE A.DataID = B.DataID
				IF (@@ERROR <> 0)
				BEGIN
				  	ROLLBACK TRANSACTION DeleteJobEx
					COMMIT TRANSACTION DeleteJobEx
					IF (@batch=0 OR @nq_debug=1)
				    		RAISERROR('DeleteJobEx: fail to insert DataHeaderDeleted.',18,-1)
				  	exec master..nqp_sp_error @pidx
				  	RETURN -1 
				END
			END 
		END 
	END 
END

IF (@nq_debug = 1)
BEGIN
	EXEC dbo.verifyJob @jobid, 'DeleteJobEx'
	IF (@@trancount = 0) 
	BEGIN
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
END

SELECT @parent_job_id = ParentJobID FROM dbo.Job WHERE JobID = @jobid
IF (@@ERROR <> 0)
BEGIN
 RAISERROR('DeleteJobEx: Error while retrieveing ParentJobID from dbo.Job for JobID = %d', 18, -1, @jobid)
 RETURN -1
END
IF(@parent_job_id IS NULL) 
BEGIN
SELECT @jstatus = Status FROM dbo.Job WHERE JobID = @jobid

  INSERT INTO #TextPtIDsFinal SELECT DataSourceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @jobid  AND Status & 0x08000000 = 0)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting DataSourceXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT DataSourceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @jobid  AND @jstatus & 0x08000000 = 0)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting DataSourceXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END


  INSERT INTO #TextPtIDsFinal SELECT ParameterXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @jobid AND Status & 0x08000000 = 0) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting ParameterXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT ParameterXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @jobid AND @jstatus & 0x08000000 = 0) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting ParameterXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END


  INSERT INTO #TextPtIDsFinal SELECT ScheduleXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @jobid AND Status & 0x08000000 = 0)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting ScheduleXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT ScheduleXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @jobid AND @jstatus & 0x08000000 = 0)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting ScheduleXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END


  INSERT INTO #TextPtIDsFinal SELECT AdvanceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @jobid  AND Status & 0x08000000 = 0) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting AdvanceXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT AdvanceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @jobid  AND @jstatus & 0x08000000 = 0) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting AdvanceXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END


  INSERT INTO #TextPtIDsFinal SELECT ActionDefXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @jobid  AND Status & 0x08000000 = 0)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting ActionDefXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT ActionDefXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @jobid  AND @jstatus & 0x08000000 = 0)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting ActionDefXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END


  INSERT INTO #TextPtIDsFinal SELECT PrivateObjListXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @jobid  AND Status & 0x08000000 = 0) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting PrivateObjListXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT PrivateObjListXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @jobid  AND @jstatus & 0x08000000 = 0) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting PrivateObjListXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END

END
ELSE
BEGIN
SELECT @jstatus = Status FROM dbo.Job WHERE JobID = @parent_job_id

  INSERT INTO #TextPtIDsFinal SELECT DataSourceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @parent_job_id  AND Status & 0x08000000 = 0)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting DataSourceXMLPt in #TextPtIDsFinal for parent jobid', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT DataSourceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @parent_job_id  AND @jstatus & 0x08000000 = 0)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting DataSourceXMLPt in #TextPtIDsFinal for parent jobid', 18, -1)
    RETURN -1
  END

  

  INSERT INTO #TextPtIDsFinal SELECT ParameterXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @parent_job_id  AND Status & 0x08000000 = 0)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting DataSourceXMLPt in #TextPtIDsFinal for parent jobid', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT ParameterXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @parent_job_id  AND @jstatus & 0x08000000 = 0)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting DataSourceXMLPt in #TextPtIDsFinal for parent jobid', 18, -1)
    RETURN -1
  END



  INSERT INTO #TextPtIDsFinal SELECT ScheduleXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @parent_job_id AND Status & 0x08000000 = 0)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting ScheduleXMLPt in #TextPtIDsFinal for parent jobid', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT ScheduleXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @parent_job_id AND @jstatus & 0x08000000 = 0)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting ScheduleXMLPt in #TextPtIDsFinal for parent jobid', 18, -1)
    RETURN -1
  END


  INSERT INTO #TextPtIDsFinal SELECT AdvanceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @parent_job_id AND Status & 0x08000000 = 0) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting AdvanceXMLPt in #TextPtIDsFinal for parent jobid', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT AdvanceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @parent_job_id AND @jstatus & 0x08000000 = 0) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting AdvanceXMLPt in #TextPtIDsFinal for parent jobid', 18, -1)
    RETURN -1
  END


  INSERT INTO #TextPtIDsFinal SELECT ActionDefXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @parent_job_id AND Status & 0x08000000 = 0)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting ActionDefXMLPt in #TextPtIDsFinal for parent jobid', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT ActionDefXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @parent_job_id AND @jstatus & 0x08000000 = 0)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting ActionDefXMLPt in #TextPtIDsFinal for parent jobid', 18, -1)
    RETURN -1
  END


  INSERT INTO #TextPtIDsFinal SELECT PrivateObjListXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @parent_job_id AND Status & 0x08000000 = 0) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting PrivateObjListXMLPt in #TextPtIDsFinal for parent jobid', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT PrivateObjListXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @parent_job_id AND @jstatus & 0x08000000 = 0) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while inserting PrivateObjListXMLPt in #TextPtIDsFinal for parent jobid', 18, -1)
    RETURN -1
  END

END
  DELETE FROM #TextPtIDs WHERE TextPointerID IN (SELECT TextPointerID FROM #TextPtIDsFinal)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error during deleting records which are valid from #TextPtIDs', 18, -1)
    RETURN -1
  END
  IF(@mpjob = 0)
  BEGIN
	  DELETE FROM dbo.TextPt WHERE TextPointerID IN (SELECT TextPointerID FROM #TextPtIDs)
	  IF (@@ERROR <> 0)
	  BEGIN
	    RAISERROR('DeleteJobEx: Error during deletion of unusable records in dbo.TextPt table', 18, -1)
	    RETURN -1
	  END
  END

  DROP TABLE #TextPtIDs
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while dropping #TextPtIDs', 18, -1)
    RETURN -1
  END

  DROP TABLE #TextPtIDsFinal
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('DeleteJobEx: Error while dropping #TextPtIDsFinal', 18, -1)
   RETURN -1
  END



COMMIT TRANSACTION DeleteJobEx
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


