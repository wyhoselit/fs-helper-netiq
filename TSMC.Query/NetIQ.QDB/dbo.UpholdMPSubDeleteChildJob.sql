IF OBJECT_ID ( 'dbo.UpholdMPSubDeleteChildJob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpholdMPSubDeleteChildJob]
GO


CREATE PROCEDURE [dbo].[UpholdMPSubDeleteChildJob] @djobid int
WITH ENCRYPTION
AS

DECLARE @rc int, @mt int, @time int
BEGIN TRANSACTION UpholdMPSubDeleteChildJob
SAVE TRANSACTION UpholdMPSubDeleteChildJob
DECLARE @w_j_status INT



SELECT @w_j_status = Status ,@mt = ModificationTime FROM dbo.Job (NOLOCK) WHERE JobID = @djobid

IF (@w_j_status = 0x108)
BEGIN
	EXEC master..nq_time @time output

	if @time < @mt + 60
	begin
		COMMIT TRANSACTION UpholdMPSubDeleteChildJob
		RETURN 0
	end
END


IF (@w_j_status & 0xFF = 1)
BEGIN		
	EXEC @rc = dbo.UpdateJobCountEx @djobid,-1
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION UpholdMPSubDeleteChildJob
		COMMIT TRANSACTION UpholdMPSubDeleteChildJob
		RAISERROR('UpholdMPSubDeleteChildJob: Failed to execute UpdateJobCountEx for JobID = %d', 10, -1, @djobid)
		RETURN -1
	END
	UPDATE dbo.Job
		
		
		SET Status = (Status & 0xBFFFF000)|0x108, VirtualJobID = NULL
		WHERE JobID = @djobid
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION UpholdMPSubDeleteChildJob
		COMMIT TRANSACTION UpholdMPSubDeleteChildJob
		RAISERROR('UpholdMPSubDeleteChildJob: Failed mark JobID = %d as pause-pending-to-be-deleted', 10, -1, @djobid)
		RETURN -1
	END
END
ELSE  
BEGIN
	UPDATE dbo.Job
		
		SET Status = Status & 0xBFFFFFFF, VirtualJobID = NULL
		WHERE JobID = @djobid
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION UpholdMPSubDeleteChildJob
		COMMIT TRANSACTION UpholdMPSubDeleteChildJob
		RAISERROR('UpholdMPSubDeleteChildJob: Failed mark JobID = %d as pause-pending-to-be-deleted', 10, -1, @djobid)
		RETURN -1
	END
	EXEC @rc = dbo.DeleteJob @djobid
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION UpholdMPSubDeleteChildJob
		COMMIT TRANSACTION UpholdMPSubDeleteChildJob
		RAISERROR('UpholdMPSubDeleteChildJob: Failed to execute DeleteJob for JobID = %d', 10, -1, @djobid)
		RETURN -1
	END
END
COMMIT TRANSACTION UpholdMPSubDeleteChildJob
RETURN 0


GO


