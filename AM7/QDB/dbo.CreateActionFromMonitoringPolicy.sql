IF OBJECT_ID ( 'dbo.CreateActionFromMonitoringPolicy', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateActionFromMonitoringPolicy]
GO


CREATE PROCEDURE [dbo].[CreateActionFromMonitoringPolicy] 
	@parentjobid int,
	@virtualjobid int
WITH ENCRYPTION
AS

DECLARE @mt int
DECLARE @stime int, @pidx int
DECLARE @actionpt int
DECLARE @rc int
DECLARE @versid int
DECLARE @propid int

exec master..nqp_sp_try 'CreateActionFromMonitoringPolicy', @pidx output, @stime output
EXEC master..nq_time @mt output

BEGIN TRANSACTION CreateActionFromMonitoringPolicy
SAVE TRANSACTION CreateActionFromMonitoringPolicy

IF NOT EXISTS (SELECT JobID FROM dbo.Job WHERE JobID=@parentjobid) 
BEGIN
	ROLLBACK TRANSACTION CreateActionFromMonitoringPolicy
	COMMIT TRANSACTION CreateActionFromMonitoringPolicy
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionFromMonitoringPolicy: invalid parentjobid %d', 18,-1,@parentjobid)
	RETURN -1
END

DECLARE job_cursor CURSOR FOR
	SELECT DISTINCT VersID, PropID FROM dbo.ParentJobProperty WHERE JobID = @parentjobid
OPEN job_cursor
IF (@@ERROR <> 0)
BEGIN
	DEALLOCATE job_cursor
	ROLLBACK TRANSACTION CreateActionFromMonitoringPolicy
	COMMIT TRANSACTION CreateActionFromMonitoringPolicy
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionFromMonitoringPolicy: job_cursor failed; parentjobid %d', 18,-1,@parentjobid)
	RETURN -1
END
FETCH NEXT FROM job_cursor INTO @versid, @propid
WHILE (@@FETCH_STATUS = 0)
BEGIN
	SELECT @actionpt = ActionDefXMLPt 
		FROM dbo.Props
		WHERE PropID = @propid
	IF (@@ERROR <> 0) 
	BEGIN
		DEALLOCATE job_cursor
		ROLLBACK TRANSACTION CreateActionFromMonitoringPolicy
		COMMIT TRANSACTION CreateActionFromMonitoringPolicy
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromMonitoringPolicy: Error while trying to retrieve ActionDefXMLPt for PropID = %d', 18,-1, @propid)
		RETURN -1
	END
	SELECT @rc = 1 FROM dbo.tmp_actions (TABLOCKX)
	IF (@@ERROR <> 0) 
	BEGIN
		DEALLOCATE job_cursor
		ROLLBACK TRANSACTION CreateActionFromMonitoringPolicy
		COMMIT TRANSACTION CreateActionFromMonitoringPolicy
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromMonitoringPolicy: Error while attempting to place TABLOCKX on dbo.tmp_actions', 18,-1)
		RETURN -1
	END
	EXEC @rc = dbo.CreateActionListFromActionDefXML @actionpt, @versid
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		DEALLOCATE job_cursor
		ROLLBACK TRANSACTION CreateActionFromMonitoringPolicy
		COMMIT TRANSACTION CreateActionFromMonitoringPolicy
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromMonitoringPolicy: Error while executing dbo.CreateActionListFromActionDefXML; parentjobid = %d', 18,-1, @parentjobid)
		RETURN -1
	END
	EXEC @rc = dbo.CreateActionFromActionList @parentjobid, @virtualjobid, @versid
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		DEALLOCATE job_cursor
		ROLLBACK TRANSACTION CreateActionFromMonitoringPolicy
		COMMIT TRANSACTION CreateActionFromMonitoringPolicy
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromMonitoringPolicy: Error while executing dbo.CreateActionFromActionList; parentjobid = %d', 18,-1, @parentjobid)
		RETURN -1
	END
	FETCH NEXT FROM job_cursor INTO @versid, @propid
END
DEALLOCATE job_cursor
COMMIT TRANSACTION CreateActionFromMonitoringPolicy
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


