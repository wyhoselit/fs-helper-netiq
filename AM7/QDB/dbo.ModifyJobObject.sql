IF OBJECT_ID ( 'dbo.ModifyJobObject', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[ModifyJobObject]
GO


CREATE PROCEDURE [dbo].[ModifyJobObject]
	@jobid int
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'ModifyJobObject', @pidx output, @stime output

BEGIN TRANSACTION ModifyJobObject
SAVE TRANSACTION ModifyJobObject

IF EXISTS (SELECT * FROM dbo.tmpJobObj WHERE TypeID IS NULL AND spid=@@SPID)
BEGIN
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION ModifyJobObject
		COMMIT TRANSACTION ModifyJobObject
		exec master..nqp_sp_error @pidx
		RAISERROR('ModifyJobObject: failed IF EXISTS (SELECT * FROM dbo.tmpJobObj WHERE TypeID IS NULL AND spid=@@SPID)',18,-1)
		RETURN -1
	END
	UPDATE dbo.tmpJobObj
		SET	TypeID = B.TypeID,
		RootSrvObjID = B.RootSrvObjID
		FROM dbo.Object B (NOLOCK)
		WHERE dbo.tmpJobObj.ObjID = B.ObjID 
		AND	dbo.tmpJobObj.TypeID IS NULL
		AND dbo.tmpJobObj.spid = @@SPID
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION ModifyJobObject
		COMMIT TRANSACTION ModifyJobObject
		exec master..nqp_sp_error @pidx
		RAISERROR('ModifyJobObject: failed to update tmpJobObj, jobid %d',18,-1,@jobid)
		RETURN -1
	END
END
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION ModifyJobObject
	COMMIT TRANSACTION ModifyJobObject
	exec master..nqp_sp_error @pidx
	RAISERROR('ModifyJobObject: failed IF EXISTS (SELECT * FROM dbo.tmpJobObj WHERE TypeID IS NULL AND spid=@@SPID)',18,-1)
	RETURN -1
END


DELETE dbo.JobObject
	WHERE JobID = @jobid
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION ModifyJobObject
	COMMIT TRANSACTION ModifyJobObject
	exec master..nqp_sp_error @pidx
	RAISERROR('ModifyJobObject: failed to delete JobObject for jobid %d',18,-1,@jobid)
	RETURN -1
END


Declare @masterstatus  int
SELECT @masterstatus = Status & 0x00004000 From dbo.Job Where JobID = @jobid
DECLARE @tmpJobList TABLE(JobID int)
IF (@masterstatus <> 0) 
BEGIN
	INSERT INTO @tmpJobList 
		Select JobID From dbo.Job Where MasterJobID = @jobid And Status & 0x08000000 = 0x00000000 
	Delete dbo.JobObject  Where JobID in (Select JobID From @tmpJobList )
END


INSERT dbo.JobObject (JobID, TargetObjID, ModificationTime, RootSrvObjID)
	SELECT @jobid, ObjID, ModificationTime, RootSrvObjID
	FROM	dbo.tmpJobObj
	WHERE spid = @@SPID
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION ModifyJobObject
	COMMIT TRANSACTION ModifyJobObject
	exec master..nqp_sp_error @pidx
	RAISERROR('ModifyJobObject: failed to insert JobObject for jobid %d',18,-1,@jobid)
	RETURN -1
END	

IF (@masterstatus <> 0) 
BEGIN
	DECLARE depjob_cursor CURSOR FOR
		SELECT JobID FROM @tmpJobList
	Declare @childjobid int
	OPEN depjob_cursor 
	FETCH NEXT FROM depjob_cursor  INTO @childjobid
	WHILE (@@FETCH_STATUS = 0)
	BEGIN
		INSERT dbo.JobObject (JobID, TargetObjID, ModificationTime, RootSrvObjID)
		SELECT @childjobid, ObjID, ModificationTime, RootSrvObjID
		FROM	dbo.tmpJobObj
		WHERE spid = @@SPID
		IF (@@ERROR<>0)
		BEGIN
			DEALLOCATE depjob_cursor 
			ROLLBACK TRANSACTION ModifyJobObject
			COMMIT TRANSACTION ModifyJobObject
			exec master..nqp_sp_error @pidx
			RAISERROR('ModifyJobObject: failed to insert JobObject for dependent jobid %d',18,-1,@childjobid)
			RETURN -1
		END	
		FETCH	NEXT FROM depjob_cursor  INTO @childjobid
	END
	DEALLOCATE depjob_cursor 

END

COMMIT TRANSACTION ModifyJobObject
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


