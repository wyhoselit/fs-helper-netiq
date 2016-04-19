IF OBJECT_ID ( 'dbo.msChangeJobStatus_new', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[msChangeJobStatus_new]
GO


CREATE PROCEDURE [dbo].[msChangeJobStatus_new]
	@jobid  int, @status int, @stoptime int = 0
WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int, @rc int, @oldstatus int
DECLARE @nq_debug int
EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	RAISERROR('msChangeJobStatus_new: failed dbo.GetGlobalPref 9999; jobid %d.', 18, -1, @jobid)
	SELECT @nq_debug = 0
END

SELECT @oldstatus = Status FROM dbo.Job (NOLOCK) WHERE JobID=@jobid AND Status&0x08000000=0
IF (@@ROWCOUNT <> 1)
BEGIN
	RAISERROR('msChangeJobStatus_new: invalid JobID %d', 18, -1, @jobid)
	RETURN -1
END
IF (@oldstatus&0x6FF = @status&0x6FF)
BEGIN
	RETURN 0
END
exec master..nqp_sp_try 'msChangeJobStatus_new', @pidx output, @stime output
BEGIN TRANSACTION msChangeJobStatus_new
SAVE TRANSACTION msChangeJobStatus_new
EXEC @rc = dbo.msChangeJobStatusEx @jobid, @status, @stoptime, 0 
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION msChangeJobStatus_new
	COMMIT TRANSACTION msChangeJobStatus_new
	RAISERROR('msChangeJobStatus_new: msChangeJobStatusEx failed; JobID %d', 18, -1, @jobid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

IF (@nq_debug = 1)
BEGIN
	EXEC dbo.verifyJob @jobid, 'msChangeJobStatus_new'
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
			RAISERROR('msChangeJobStatus_new: failed to remove child jobs for deleted object; JobID %d', 18, -1, @jobid)
			RETURN -1
		END
	
		UPDATE 	dbo.Job 	SET Status = 1207961601 
		WHERE 	JobID IN (SELECT ParentJobID 	FROM Job WHERE ParentJobID is not null
			and Status & 0x08000000 = 0x08000000)
		AND 	JobID NOT IN (SELECT ParentJobID 	FROM Job WHERE ParentJobID is not null
			and Status & 0x08000000 = 0)
		IF (@@ERROR<>0)
		BEGIN 
			RAISERROR('msChangeJobStatus_new: failed to change status of parent jobs for deleted object; JobID %d', 18, -1, @jobid)
			RETURN -1
		END
	END
END


COMMIT TRANSACTION msChangeJobStatus_new
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


