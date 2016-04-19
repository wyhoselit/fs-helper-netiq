IF OBJECT_ID ( 'dbo.SetJobStatus', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[SetJobStatus]
GO


CREATE PROCEDURE [dbo].[SetJobStatus]
	@machinename varchar(128 ),
	@oldstatus int, 
	@newstatus int	
WITH ENCRYPTION
AS


DECLARE @jobid int, @cnt int, @now int, @pause int, @pidx int, @stime int, 
	@machineobjid int
DECLARE @rc int
exec master..nqp_sp_try 'SetJobStatus', @pidx output, @stime output

SELECT @machinename=UPPER(@machinename)
SELECT @machineobjid=ObjID
  FROM dbo.Object
  WHERE Name=@machinename
	AND TypeID in (SELECT TypeID from dbo.fnListAllMachineType(0) )

	AND Status&0x08000000=0
IF (@@ROWCOUNT<>1)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('SetJobStatus: invalid machinename %s',18,-1,@machinename)
  RETURN -1
END

BEGIN TRANSACTION SetJobStatus
SAVE TRANSACTION SetJobStatus

SELECT @cnt=
  CASE WHEN (@oldstatus&0x800000FF=1 AND @newstatus&0xFF<>1)  THEN -1
       WHEN (@oldstatus&0x80000000  = 0 AND @oldstatus&0xFF<>1 AND @newstatus&0xFF=1)  THEN 1
       ELSE 0
  END
IF (@cnt <> 0)
BEGIN
  
  DECLARE j_p INSENSITIVE CURSOR FOR SELECT JobID FROM dbo.Job
    WHERE MachineObjID=@machineobjid AND ParentJobID IS NOT NULL AND (Status&0xAFFFFFFF  = @oldstatus)
    FOR READ ONLY
  OPEN j_p 
  FETCH NEXT FROM j_p INTO @jobid
  WHILE (@@FETCH_STATUS=0)
  BEGIN 
    EXEC dbo.UpdateJobCountEx @jobid, @cnt
    FETCH NEXT FROM j_p INTO @jobid
  END
  DEALLOCATE j_p
END
exec master..nq_now @now output

IF (@newstatus&0xFF=4 OR @newstatus&0xFF=0x40 OR @newstatus&0xFF=0x80)
  SELECT @pause = 1
ELSE
  SELECT @pause = 0

UPDATE dbo.Job
  SET	Status=(Status&0xDFFFFF00|@newstatus),
	PauseTime=CASE WHEN @pause=1 THEN @now ELSE PauseTime END 
  FROM dbo.Job
  WHERE MachineObjID=@machineobjid AND ParentJobID IS NOT NULL AND (Status&0xAFFFFFFF  =@oldstatus)
IF (@@ERROR<>0)
BEGIN
  ROLLBACK TRANSACTION SetJobStatus
  COMMIT TRANSACTION SetJobStatus
  exec master..nqp_sp_error @pidx 
  RAISERROR('SetJobStatus: failed with machinename %s, oldstatus %x, newstatus %x',18,-1,@machinename,@oldstatus,@newstatus)
  RETURN -1
END

DECLARE job_p INSENSITIVE CURSOR FOR SELECT JobID FROM dbo.Job WHERE ParentJobID IS NULL 
AND MachineObjID=@machineobjid AND Status&0x08000800 = 0 FOR READ ONLY 
OPEN job_p
FETCH NEXT FROM job_p INTO @jobid
WHILE (@@FETCH_STATUS = 0)
BEGIN
  EXEC @rc=dbo.set_parentjobrecountstatus @jobid, 1 
  IF (@@ERROR<>0)
  BEGIN
	  ROLLBACK TRANSACTION SetJobStatus
	  COMMIT TRANSACTION SetJobStatus
	  exec master..nqp_sp_error @pidx 
	  RAISERROR('SetJobStatus: failed to set_parentjobrecountstatus Jobid %d',18,-1,@jobid)
	  RETURN -1
  END 
  FETCH NEXT FROM job_p INTO @jobid 
END
DEALLOCATE job_p

COMMIT TRANSACTION SetJobStatus 
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


