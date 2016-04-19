IF OBJECT_ID ( 'dbo.RestartErroredJobs', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[RestartErroredJobs]
GO


CREATE PROCEDURE [dbo].[RestartErroredJobs]
WITH ENCRYPTION
AS
DECLARE @rc int
DECLARE @mt int
DECLARE @now int
DECLARE @stime int, @pidx int
DECLARE @maxerrorcount int


DECLARE @val int, @currenterrorcount int, @w_jobid int
DECLARE @operation VARCHAR(40), @w_ksname VARCHAR(256), @w_versid int, @w_buildid varchar(20), @w_sourceid int


DELETE dbo.JobErrorCount WHERE JobID NOT IN (SELECT JobID FROM dbo.Job WHERE Status&0x08000000 = 0)

exec master..nqp_sp_try 'RestartErroredJobs', @pidx output, @stime output
EXEC master..nq_time @mt output
EXEC master..nq_now @now output

CREATE TABLE #errorjobs (JobID int, VirtualJobID int NULL, MaxErrorCount int NOT NULL DEFAULT(0), CurrentErrorCount int NOT NULL DEFAULT(0))

BEGIN TRANSACTION RestartErroredJobs
SAVE TRANSACTION RestartErroredJobs

EXEC @rc = dbo.GetGlobalPref 73, @maxerrorcount OUTPUT
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION RestartErroredJobs
	COMMIT TRANSACTION RestartErroredJobs
	exec master..nqp_sp_error @pidx
	RAISERROR('RestartErroredJobs: Error while Fetching GlobalPref for id = 73 => ErrorOutJobRestart', 18,-1)
	RETURN -1
END
INSERT #errorjobs (JobID, MaxErrorCount)
 SELECT DISTINCT JobID, @maxerrorcount
  FROM dbo.JobErrorCount 
   WHERE HasBeenPolled = 0
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION RestartErroredJobs
	COMMIT TRANSACTION RestartErroredJobs
	exec master..nqp_sp_error @pidx
	RAISERROR('RestartErroredJobs: Error while inserting into #errorjobs', 18,-1)
	RETURN -1
END
UPDATE #errorjobs
 SET VirtualJobID = B.VirtualJobID
  FROM #errorjobs A, dbo.Job B
   WHERE A.JobID = B.JobID
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION RestartErroredJobs
	COMMIT TRANSACTION RestartErroredJobs
	exec master..nqp_sp_error @pidx
	RAISERROR('RestartErroredJobs: Error while updating #errorjobs with VirtualJobID', 18,-1)
	RETURN -1
END
UPDATE #errorjobs
 SET MaxErrorCount = C.NumberOfRetry
  FROM #errorjobs A, dbo.VirtualJob B, dbo.MonitoringPolicy C
   WHERE A.VirtualJobID = B.VirtualJobID
   AND B.MonitoringPolicyID = C.MonitoringPolicyID
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION RestartErroredJobs
	COMMIT TRANSACTION RestartErroredJobs
	exec master..nqp_sp_error @pidx
	RAISERROR('RestartErroredJobs: Error while updating #errrojobs', 18,-1)
	RETURN -1
END

DELETE #errorjobs
 WHERE MaxErrorCount = 0 
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION RestartErroredJobs
	COMMIT TRANSACTION RestartErroredJobs
	exec master..nqp_sp_error @pidx
	RAISERROR('RestartErroredJobs: Error while deleting #errrojobs(1)', 18,-1)
	RETURN -1
END
UPDATE #errorjobs
 SET CurrentErrorCount = ErrorCount
  FROM #errorjobs A, dbo.JobErrorCount B
   WHERE A.JobID = B.JobID
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION RestartErroredJobs
	COMMIT TRANSACTION RestartErroredJobs
	exec master..nqp_sp_error @pidx
	RAISERROR('RestartErroredJobs: Error while deleting #errrojobs(1)', 18,-1)
	RETURN -1
END
DELETE #errorjobs
 WHERE MaxErrorCount < CurrentErrorCount
  AND MaxErrorCount <> -1
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION RestartErroredJobs
	COMMIT TRANSACTION RestartErroredJobs
	exec master..nqp_sp_error @pidx
	RAISERROR('RestartErroredJobs: Error while deleting #errrojobs(2)', 18,-1)
	RETURN -1
END
UPDATE dbo.Job
 SET Status = (Status & 0xFFFF8000) | 0x2	
  FROM dbo.Job A, #errorjobs B 				
   WHERE A.JobID = B.JobID				
   AND A.Status&0x08000000 = 0
   AND A.Status&0x100 = 0  			
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION RestartErroredJobs
	COMMIT TRANSACTION RestartErroredJobs
	exec master..nqp_sp_error @pidx
	RAISERROR('RestartErroredJobs: Error while deleting #errrojobs(2)', 18,-1)
	RETURN -1
END

UPDATE C 
 SET C.Status = C.Status | 0x00000800 
  FROM dbo.Job A, #errorjobs B, dbo.Job C
   WHERE A.JobID = B.JobID
   AND ISNULL(A.ParentJobID,0) = C.JobID
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION RestartErroredJobs
	COMMIT TRANSACTION RestartErroredJobs
	exec master..nqp_sp_error @pidx
	RAISERROR('RestartErroredJobs: Error while updating Job for parent status info', 18,-1)
	RETURN -1
END
UPDATE dbo.JobErrorCount
 SET HasBeenPolled = 1
  WHERE HasBeenPolled <> 1
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION RestartErroredJobs
	COMMIT TRANSACTION RestartErroredJobs
	exec master..nqp_sp_error @pidx
	RAISERROR('RestartErroredJobs: Error while updating polled nature of dbo.JobErrorCount', 18,-1)
	RETURN -1
END
COMMIT TRANSACTION RestartErroredJobs


EXEC dbo.GetGlobalPref 28 , @val output
IF (@val = 1)
BEGIN
	DECLARE jobHistory_cursor CURSOR FOR
		SELECT A.JobID, A.KSName, A.VersID, A.BuildID, A.SourceID, B.CurrentErrorCount
		 FROM dbo.Job A (NOLOCK), #errorjobs B
		  WHERE A.JobID = B.JobID
		  AND A.Status&0x08000000 = 0
	OPEN jobHistory_cursor
	FETCH NEXT FROM jobHistory_cursor INTO
		@w_jobid, @w_ksname, @w_versid, @w_buildid, @w_sourceid, @currenterrorcount 
	WHILE (@@FETCH_STATUS = 0)
	BEGIN
		SET @operation = 'AutoRestartErrorJob RestartCount='+CONVERT(varchar(3),@currenterrorcount)
		EXEC @rc = dbo.CreateJobHistory @w_jobid, @w_ksname, 2, @operation, @w_versid, @w_buildid, @w_sourceid
		IF (@rc<>0)
		BEGIN
			DEALLOCATE jobHistory_cursor
			exec master..nqp_sp_error @pidx
			RAISERROR('RestartErroredJobs: Error while updating polled nature of dbo.JobErrorCount', 18,-1)
			RETURN -1
		END
		FETCH NEXT FROM jobHistory_cursor INTO
			@w_jobid, @w_ksname, @w_versid, @w_buildid, @w_sourceid, @currenterrorcount 
	END
	DEALLOCATE jobHistory_cursor
END
exec master..nqp_sp_done @pidx, @stime

RETURN 0


GO


