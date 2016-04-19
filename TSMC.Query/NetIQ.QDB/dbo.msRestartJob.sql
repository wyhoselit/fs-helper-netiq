IF OBJECT_ID ( 'dbo.msRestartJob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[msRestartJob]
GO


CREATE PROCEDURE [dbo].[msRestartJob] 
 @jobid int,
 @stoptime int = 0
WITH ENCRYPTION
AS
SET NOCOUNT ON


DECLARE @val int
DECLARE @rc  int
DECLARE @stime int, @pidx int
DECLARE @oldStatusStr VARCHAR(15), @newStatusStr VARCHAR(40), @newstatus int,
 @w_ksname VARCHAR(40), @w_versid int, @w_buildid varchar(20), @w_sourceid int

EXEC master..nqp_sp_try 'msRestartJob', @pidx output, @stime output

EXEC @rc = dbo.GetGlobalPref 28 , @val output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
 EXEC master..nqp_sp_error @pidx
 RAISERROR('msRestartJob: failed GetGlobalPref 28', 18, -1)
 RETURN -1
END
DECLARE @nq_debug int
EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
 RAISERROR('failed dbo.GetGlobalPref 9999.', 18, -1)
 exec master..nqp_sp_error @pidx
 RETURN -1
END
 
BEGIN TRANSACTION msRestartJob
SAVE TRANSACTION msRestartJob
IF EXISTS (SELECT JobID FROM dbo.Job WHERE JobID = @jobid AND Status & 0x18000000 = 0x10000000)
BEGIN
 IF (@@ERROR <> 0)
 BEGIN
  ROLLBACK TRANSACTION msRestartJob
  COMMIT TRANSACTION msRestartJob
  EXEC master..nqp_sp_error @pidx
  RAISERROR('msRestartJob: failed in IF EXISTS (SELECT JobID FROM dbo.Job WHERE JobID = @jobid AND Status & 0x18000000 = 0x10000000)',18,-1)
  RETURN -1 
 END
 DECLARE @now int
 EXEC master..nq_now @now output
 UPDATE dbo.Job
  SET Status = (Status & 0xEFFFFF00) | 0x02,
     MCPauseTime =CASE WHEN @stoptime = 0 THEN @now ELSE @stoptime END
   WHERE JobID = @jobid
 IF (@@ERROR <> 0)
 BEGIN
  ROLLBACK TRANSACTION msRestartJob
  COMMIT TRANSACTION msRestartJob
  EXEC master..nqp_sp_error @pidx
  RAISERROR('msRestartJob: UPDATE dbo.Job SET Status ... failed; jobid %d',18,-1, @jobid)
  RETURN -1 
 END
END
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION msRestartJob
	COMMIT TRANSACTION msRestartJob
	EXEC master..nqp_sp_error @pidx
	RAISERROR('msRestartJob: failed in IF EXISTS (SELECT JobID FROM dbo.Job WHERE JobID = @jobid AND Status & 0x18000000 = 0x10000000)',18,-1)
	RETURN -1 
END

IF (@val = 1)
BEGIN
 SELECT @newstatus = Status, @w_ksname = KSName, @w_versid= VersID, @w_buildid = BuildID, @w_sourceid = SourceID
  FROM dbo.Job (NOLOCK)
   WHERE JobID = @jobid
 SET @newStatusStr = 'MS Restarting Job'
 EXEC @rc = dbo.CreateJobHistory @jobid, @w_ksname, @newstatus, @newStatusStr , @w_versid, @w_buildid, @w_sourceid
 IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
 BEGIN
  ROLLBACK TRANSACTION msRestartJob
  COMMIT TRANSACTION msRestartJob
  EXEC master..nqp_sp_error @pidx
  RAISERROR('msRestartJob: CreateJobHistory failed, jobid %d',18,-1,@jobid)
  RETURN -1
 END
END
 
IF (@nq_debug = 1)
BEGIN
 EXEC dbo.verifyJob @jobid, 'msRestartJob'
 IF (@@trancount = 0) 
 BEGIN
  exec master..nqp_sp_error @pidx
  RETURN -1
 END
END


IF EXISTS (SELECT 1 FROM Job 	WHERE 	VirtualJobID IS NOT NULL 
				AND	ParentJobID IS NOT NULL
				AND	JobID = @jobid)
BEGIN
	IF EXISTS (SELECT 1 FROM dbo.Job
			WHERE 	VirtualJobID IS NOT NULL
			AND 	ParentJobID IS NOT NULL
			AND	Status & 0x08000000 = 0
			AND	JobID NOT IN (Select Distinct JobID from JobObject Where Status & 0x08000000 = 0))
	BEGIN
		UPDATE 	dbo.Job		SET Status = 0x08000000 
		WHERE 	VirtualJobID IS NOT NULL
		AND 	ParentJobID IS NOT NULL
		AND	Status & 0x08000000 = 0
		AND	JobID NOT IN (Select Distinct JobID from JobObject Where Status & 0x08000000 = 0)
		IF (@@ERROR<>0)
		BEGIN 
			RAISERROR('msRestartJob: failed to remove child jobs for deleted object; JobID %d', 18, -1, @jobid)
			RETURN -1
		END
	
		UPDATE 	dbo.Job 	SET Status = 1207961601 
		WHERE 	JobID IN (SELECT ParentJobID 	FROM Job WHERE ParentJobID is not null
			and Status & 0x08000000 = 0x08000000)
		AND 	JobID NOT IN (SELECT ParentJobID 	FROM Job WHERE ParentJobID is not null
			and Status & 0x08000000 = 0)
		IF (@@ERROR<>0)
		BEGIN 
			RAISERROR('msRestartJob: failed to change status of parent jobs for deleted object; JobID %d', 18, -1, @jobid)
			RETURN -1
		END
	END
END

COMMIT TRANSACTION msRestartJob
EXEC master..nqp_sp_done @pidx, @stime
RETURN 0


GO


