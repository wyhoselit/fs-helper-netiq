IF OBJECT_ID ( 'dbo.CreateJobObject', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateJobObject]
GO


CREATE PROCEDURE [dbo].[CreateJobObject]
	@jobid int
WITH ENCRYPTION
AS
CREATE TABLE #tmp1 
	( 
	 MachineObjID int NULL,
	 ChildJobID int NULL,
	 KSTypeID int NULL
	)
IF (@@ERROR<>0)
BEGIN
	RAISERROR('CreateJobObject: failed to create #tmp1, jobid %d',18,-1,@jobid)
	RETURN -1
END

CREATE TABLE #tmp2
	( 
	 ChildJobID int NULL
	)
IF (@@ERROR<>0)
BEGIN
	RAISERROR('CreateJobObject: failed to create #tmp2, jobid %d',18,-1,@jobid)
	RETURN -1
END

DECLARE @status int
DECLARE @parentjobid int
	
SELECT @parentjobid = ParentJobID FROM dbo.Job (NOLOCK) WHERE JobID = @jobid AND Status&0x08000000=0
IF (@@ROWCOUNT <> 1)
BEGIN
	RAISERROR('CreateJobObject: invalid jobid %d',18,-1,@jobid)
	RETURN -1
END

BEGIN TRANSACTION CreateJobObject
SAVE TRANSACTION CreateJobObject

IF EXISTS (SELECT * FROM dbo.tmpJobObj (NOLOCK) WHERE TypeID IS NULL AND spid=@@SPID)
BEGIN
	UPDATE dbo.tmpJobObj
		SET	TypeID = B.TypeID,
		MachineObjID = B.RootMachineObjID,
		RootSrvObjID = B.RootSrvObjID
		FROM dbo.Object B (NOLOCK)
		WHERE dbo.tmpJobObj.ObjID = B.ObjID 
		AND	dbo.tmpJobObj.TypeID IS NULL
		AND dbo.tmpJobObj.spid = @@SPID
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION CreateJobObject
		COMMIT TRANSACTION CreateJobObject
		RAISERROR('CreateJobObject: failed to update tmpJobObj, jobid %d',18,-1,@jobid)
		RETURN -1
	END
END

IF (@parentjobid IS NULL)	
BEGIN
	INSERT 	#tmp1 (MachineObjID, ChildJobID, KSTypeID)
		SELECT 	A.MachineObjID, A.JobID, C.TypeID
		FROM	dbo.Job A (NOLOCK), dbo.KS B (NOLOCK), dbo.KS_ObjectType C (NOLOCK)	
		WHERE	A.ParentJobID = @jobid AND A.KSName = B.Name AND A.VersID = B.VersID AND A.LangID = B.LangID AND B.KSID = C.KSID
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION CreateJobObject
		COMMIT TRANSACTION CreateJobObject
		RAISERROR('CreateJobObject: failed to insert #tmp1, jobid %d',18,-1,@jobid)
		RETURN -1
	END

	SELECT @status = A.Status FROM dbo.VirtualKS A (NOLOCK), dbo.Job B (NOLOCK) WHERE B.JobID = @jobid AND A.Name = B.KSName
	IF (@status & 0x00200000 <> 0x00200000) 
	BEGIN
		INSERT 	dbo.JobObject (JobID, TargetObjID, ModificationTime, RootSrvObjID)
			SELECT DISTINCT A.ChildJobID, B.ObjID, B.ModificationTime, B.RootSrvObjID
			FROM	#tmp1 A, dbo.tmpJobObj B (NOLOCK)
			WHERE	A.KSTypeID = B.TypeID
			AND	A.MachineObjID = B.MachineObjID
			AND	B.spid = @@SPID
		IF (@@ERROR<>0)
		BEGIN
			ROLLBACK TRANSACTION CreateJobObject
			COMMIT TRANSACTION CreateJobObject
			RAISERROR('CreateJobObject: failed to insert JobObject (no folderlist), jobid %d',18,-1,@jobid)
			RETURN -1
		END
	END
	ELSE  
	BEGIN
		INSERT 	dbo.JobObject (JobID, TargetObjID, ModificationTime, RootSrvObjID)
			SELECT DISTINCT A.ChildJobID, B.ObjID, B.ModificationTime, B.RootSrvObjID
			FROM	#tmp1 A, dbo.tmpJobObj B (NOLOCK)
			WHERE	A.KSTypeID = B.TypeID
			AND	B.spid = @@SPID
		IF (@@ERROR<>0)
		BEGIN
			ROLLBACK TRANSACTION CreateJobObject
			COMMIT TRANSACTION CreateJobObject
			RAISERROR('CreateJobObject: failed to insert JobObject (folderlist), jobid %d',18,-1,@jobid)
			RETURN -1
		END
	END
END
ELSE 
BEGIN
	SELECT @status = A.Status
		FROM dbo.KS A (NOLOCK), dbo.Job B (NOLOCK)
		WHERE B.JobID = @jobid
		AND A.Name = B.KSName
		AND A.VersID = B.VersID
		AND A.LangID = B.LangID
	IF (@status & 0x00200000 <> 0x00200000) 
	BEGIN
		INSERT 	#tmp1 (MachineObjID, ChildJobID, KSTypeID)
			SELECT 	A.MachineObjID, A.JobID, C.TypeID
			FROM	dbo.Job A (NOLOCK), dbo.KS B (NOLOCK), dbo.KS_ObjectType C (NOLOCK)
			WHERE	A.JobID = @jobid
			AND A.KSName = B.Name
			AND B.KSID = C.KSID
			AND A.VersID = B.VersID
			AND A.LangID = B.LangID
		IF (@@ERROR<>0)
		BEGIN
			ROLLBACK TRANSACTION CreateJobObject
			COMMIT TRANSACTION CreateJobObject
			RAISERROR('CreateJobObject: failed to insert #tmp1 (no folderlist), jobid %d',18,-1,@jobid)
			RETURN -1
		END

		INSERT 	dbo.JobObject (JobID, TargetObjID, ModificationTime, RootSrvObjID)
			SELECT DISTINCT A.ChildJobID, B.ObjID, B.ModificationTime, B.RootSrvObjID
			FROM	#tmp1 A, dbo.tmpJobObj B (NOLOCK)
			WHERE	A.KSTypeID = B.TypeID
			AND	A.MachineObjID = B.MachineObjID
			AND	B.spid = @@SPID
		IF (@@ERROR<>0)
		BEGIN
			ROLLBACK TRANSACTION CreateJobObject
			COMMIT TRANSACTION CreateJobObject
			RAISERROR('CreateJobObject: failed to insert JobObject (no folderlist), jobid %d',18,-1,@jobid)
			RETURN -1
		END	
	END
	ELSE  
	BEGIN
		INSERT 	#tmp1 (MachineObjID, ChildJobID, KSTypeID)
			SELECT 	A.MachineObjID, A.JobID, C.TypeID
			FROM	dbo.Job A (NOLOCK), dbo.KS B (NOLOCK), dbo.KS_ObjectType C (NOLOCK)
			WHERE	A.JobID = @jobid AND A.KSName = B.Name AND B.KSID = C.KSID
			AND A.VersID = B.VersID
			AND A.LangID = B.LangID
		IF (@@ERROR<>0)
		BEGIN
			ROLLBACK TRANSACTION CreateJobObject
			COMMIT TRANSACTION CreateJobObject
			RAISERROR('CreateJobObject: failed to insert #tmp1 (folderlist), jobid %d',18,-1,@jobid)
			RETURN -1
		END

		INSERT 	#tmp2 (ChildJobID)	
			SELECT JobID FROM dbo.Job (NOLOCK) WHERE ParentJobID = @parentjobid AND JobID <> @jobid
		IF (@@ERROR<>0)
		BEGIN
			ROLLBACK TRANSACTION CreateJobObject
			COMMIT TRANSACTION CreateJobObject
			RAISERROR('CreateJobObject: failed to insert #tmp2 (folderlist), jobid %d',18,-1,@jobid)
			RETURN -1
		END

		INSERT 	dbo.JobObject (JobID, TargetObjID, ModificationTime, RootSrvObjID)
			SELECT DISTINCT A.ChildJobID, B.ObjID, B.ModificationTime, B.RootSrvObjID
			FROM	#tmp2 A, dbo.tmpJobObj B (NOLOCK)
			WHERE B.spid = @@SPID
		IF (@@ERROR<>0)
		BEGIN
			ROLLBACK TRANSACTION CreateJobObject
			COMMIT TRANSACTION CreateJobObject
			RAISERROR('CreateJobObject: failed to insert JobObject (folderlist), jobid %d',18,-1,@jobid)
			RETURN -1
		END
	END
END
COMMIT TRANSACTION CreateJobObject
DROP TABLE #tmp1
DROP TABLE #tmp2
RETURN 0


GO


