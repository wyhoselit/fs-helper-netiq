IF OBJECT_ID ( 'dbo.SetSingleJobStatus', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[SetSingleJobStatus]
GO


CREATE PROCEDURE [dbo].[SetSingleJobStatus]
	@jobid int,
	@oldstatus int, 
	@newstatus int	
WITH ENCRYPTION
AS



BEGIN TRANSACTION SetSingleJobStatus
SAVE TRANSACTION SetSingleJobStatus
DECLARE @cnt int, @now int, @pause int, @parentjobid int

SELECT @parentjobid=ParentJobID FROM dbo.Job WHERE JobID=@jobid AND Status&0x08000000=0
IF (@@ROWCOUNT <> 1)
BEGIN
  ROLLBACK TRANSACTION SetSingleJobStatus
  COMMIT TRANSACTION SetSingleJobStatus
  RAISERROR('SetSingleJobStatus: invalid jobid %d',18,-1,@jobid)
  RETURN -1
END
IF (@parentjobid IS NULL)
BEGIN
  
  COMMIT TRANSACTION SetSingleJobStatus
  RETURN 0
END

SELECT @cnt=
  CASE WHEN (@oldstatus&0x800000FF=1 AND @newstatus&0xFF<>1)  THEN -1
       WHEN (@oldstatus&0x80000000  = 0 AND @oldstatus&0xFF<>1 AND @newstatus&0xFF=1)  THEN 1
       ELSE 0
  END
IF (@cnt <> 0)
BEGIN
  EXEC dbo.UpdateJobCountEx @jobid, @cnt
END
exec master..nq_now @now output

IF (@newstatus&0xFF=4 OR @newstatus&0xFF=0x40 OR @newstatus&0xFF=0x80)
  SELECT @pause = 1
ELSE
  SELECT @pause = 0
UPDATE dbo.Job
  SET	Status=(Status&0xDFFFFF00|@newstatus),
	PauseTime=CASE WHEN @pause=1 THEN @now ELSE PauseTime END 
  WHERE JobID=@jobid AND (Status&0xAFFFFFFF  =@oldstatus)
IF (@@ERROR<>0)
BEGIN
  ROLLBACK TRANSACTION SetSingleJobStatus
  COMMIT TRANSACTION SetSingleJobStatus
  RAISERROR('SetSingleJobStatus: failed with jobid %d, oldstatus %x, newstatus %x',18,-1,@jobid,@oldstatus,@newstatus)
  RETURN -1
END

EXEC dbo.set_parentjobrecountstatus @parentjobid, 1
IF (@@ERROR<>0)
BEGIN
  ROLLBACK TRANSACTION SetSingleJobStatus
  COMMIT TRANSACTION SetSingleJobStatus
  RAISERROR('SetSingleJobStatus: failed set_parentjobrecountstatus jobid %d',18,-1,@parentjobid)
  RETURN -1
END
COMMIT TRANSACTION SetSingleJobStatus 
RETURN 0


GO


