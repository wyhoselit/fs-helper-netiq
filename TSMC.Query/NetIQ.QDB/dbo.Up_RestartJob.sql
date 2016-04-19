IF OBJECT_ID ( 'dbo.Up_RestartJob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Up_RestartJob]
GO


CREATE Procedure [dbo].[Up_RestartJob]
    @jobid int  
WITH ENCRYPTION
As

Declare @mt       int
Declare @rc       int
Declare @versid   int
Declare @sourceid int
Declare @status   int
Declare @ksname   varchar(256)
Declare @buildid  varchar(20)
Declare @operation varchar(40)
Declare @newstatus  int
Declare @origstatus int
Declare @actualstatus int
Declare @pidx int, @stime int

Exec master..nqp_sp_try 'Up_RestartJob', @pidx output, @stime output

EXEC @rc = dbo.ifadmin
IF (@@error<>0)
BEGIN
    RAISERROR('Up_RestartJob: ifadmin returns error',18,-1)
    Exec master..nqp_sp_error @pidx
    RETURN -1
END
IF (@rc=0)
BEGIN
    RAISERROR('Up_RestartJob: non-admin user cannot perform job upgrade.',18,-1)
    Exec master..nqp_sp_error @pidx
    RETURN -1
END

EXEC master..nq_time @mt output

BEGIN TRANSACTION Up_RestartJob
SAVE  TRANSACTION Up_RestartJob

SELECT @ksname  = KSName, 
       @status  = Status,
       @versid  = VersID,
       @sourceid = SourceID, 
       @buildid = BuildID 
  FROM dbo.Job 
  WHERE JobID=@jobid 
  AND  Status&0x48000000 = 0
  And  ParentJobID IS NOT NULL

IF (@@rowcount <> 1 Or @@error <> 0)
BEGIN
   ROLLBACK TRANSACTION Up_RestartJob
   COMMIT TRANSACTION Up_RestartJob
   Raiserror('Up_RestartJob: child job %d does not exist.',18,-1,@jobid)
   Exec master..nqp_sp_error @pidx
   Return -1
END

UPDATE  dbo.Job 
 SET  Status = Status |(CASE WHEN (@status&1=1) THEN 0x10000000 ELSE 0  END),
        ModificationTime = @mt
 WHERE  JobID = @jobid

IF (@@ERROR <> 0)
BEGIN
  ROLLBACK TRANSACTION Up_RestartJob
  COMMIT TRANSACTION Up_RestartJob
  RAISERROR('Up_RestartJob: failed to update Job, jobid=%d.', 18, -1, @jobid)
  Exec master..nqp_sp_error @pidx
  RETURN -1
END

Select @operation = 'Upgrade job to the latest version.'

EXEC @rc = dbo.CreateJobHistory @jobid, @ksname, @status, @operation, @versid, @buildid, @sourceid
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
  ROLLBACK TRANSACTION Up_RestartJob
  COMMIT TRANSACTION Up_RestartJob
  RAISERROR('Up_RestartJob: CreateJobHistory failed, jobid %d',18,-1,@jobid)
  Exec master..nqp_sp_error @pidx
  RETURN -1
END

Select @status = Status 
       From dbo.Job 
       Where JobID = @jobid 
       AND  Status&0x48000000 = 0
       And  ParentJobID IS NOT NULL
Select @newstatus = 0x08
EXEC @rc = dbo.uiChangeJobStatus @jobid, @newstatus, @status, @actualstatus output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
  ROLLBACK TRANSACTION Up_RestartJob
  COMMIT TRANSACTION Up_RestartJob
  RAISERROR('Up_RestartJob: uiChangeJobStatus failed, jobid %d',18,-1,@jobid)
  Exec master..nqp_sp_error @pidx
  RETURN -1
END
COMMIT TRANSACTION
Exec master..nqp_sp_done @pidx, @stime
Return 0


GO


