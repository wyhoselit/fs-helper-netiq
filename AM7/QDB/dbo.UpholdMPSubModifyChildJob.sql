IF OBJECT_ID ( 'dbo.UpholdMPSubModifyChildJob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpholdMPSubModifyChildJob]
GO


CREATE PROCEDURE [dbo].[UpholdMPSubModifyChildJob]
	@jobid int, @machineobjid int, @objid int, @serverobjid int, @typeid int
WITH ENCRYPTION
AS





DECLARE @rc int

BEGIN TRANSACTION UpholdMPSubModifyChildJob
SAVE TRANSACTION UpholdMPSubModifyChildJob

DECLARE @mt int, @ksid int
EXEC master..nq_time @mt output
IF NOT EXISTS (SELECT * FROM dbo.JobObject (NOLOCK) WHERE JobID = @jobid AND TargetObjID = @objid AND Status & 0x08000000 = 0)
BEGIN



	DELETE dbo.JobObject
	 WHERE JobID = @jobid
	 AND Status & 0x08000000 = 0x08000000 
         AND TargetObjID = @objid
	
	SELECT @ksid = A.KSID 
		FROM dbo.KS A (NOLOCK), dbo.Job B (NOLOCK)
		WHERE A.Name = B.KSName
		AND A.VersID = B.VersID
		AND B.JobID = @jobid
	IF (@@ROWCOUNT<>1) OR (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION UpholdMPSubModifyChildJob
		COMMIT TRANSACTION UpholdMPSubModifyChildJob
		RAISERROR('UpholdMPSubModifyChildJob: Failed to retrieve @ksid for JobID = %d', 10, -1, @jobid)
		RETURN -1
	END

	IF EXISTS (SELECT * FROM dbo.KS_ObjectType (NOLOCK) WHERE KSID = @ksid AND TypeID = @typeid)
	BEGIN
		INSERT dbo.JobObject (JobID, TargetObjID, ModificationTime, RootSrvObjID, Status)
			VALUES (@jobid, @objid, @mt, @serverobjid, 0)
		IF (@@ROWCOUNT<>1) OR (@@ERROR<>0)
		BEGIN
			ROLLBACK TRANSACTION UpholdMPSubModifyChildJob
			COMMIT TRANSACTION UpholdMPSubModifyChildJob
			RAISERROR('UpholdMPSubModifyChildJob: Failed to insert into JobObject table for JobID = %d, ObjID = ', 10, -1, @jobid, @objid)
			RETURN -1
		END
		IF EXISTS (SELECT * FROM dbo.Job (NOLOCK) WHERE JobID = @jobid AND Status & 0x1= 0x1)
		BEGIN
			EXEC @rc = dbo.UpdateJobCountEx @jobid,-1
			IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
			BEGIN
				ROLLBACK TRANSACTION UpholdMPSubModifyChildJob
				COMMIT TRANSACTION UpholdMPSubModifyChildJob
				RAISERROR('UpholdMPSubModifyChildJob: Failed to execute UpdateJobCountEx for JobID = %d', 10, -1, @jobid)
				RETURN -1
			END
		END
		UPDATE dbo.Job
			SET Status = CASE WHEN Status & 0x1 = 0x1 THEN (Status & 0xFFFF8000) | 0x10000008 ELSE Status END
			FROM dbo.Job 
			WHERE JobID = @jobid
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION UpholdMPSubModifyChildJob
			COMMIT TRANSACTION UpholdMPSubModifyChildJob
			RAISERROR('UpholdMPSubModifyChildJob: Failed to Update restart bit for JobID = %d', 10, -1, @jobid)
			RETURN -1
		END

	END
END
COMMIT TRANSACTION UpholdMPSubModifyChildJob
RETURN 0


GO


