IF OBJECT_ID ( 'dbo.CreateJobObjectFromMonitoringPolicy', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateJobObjectFromMonitoringPolicy]
GO


CREATE PROCEDURE [dbo].[CreateJobObjectFromMonitoringPolicy]
	@jobid int, 
	@viewid int, 
	@machobjid int
WITH ENCRYPTION

AS
DECLARE @mt int
DECLARE @status int
EXEC master..nq_time @mt output


IF NOT EXISTS (SELECT JobID FROM dbo.Job (NOLOCK) WHERE JobID=@jobid AND ParentJobID IS NOT NULL AND Status&0x08000000=0)
BEGIN
	RAISERROR('CreateJobObjectFromMonitoringPolicy: invalid jobid %d',18,-1,@jobid)
	RETURN -1
END

IF NOT EXISTS (SELECT ViewID FROM dbo.Views (NOLOCK) WHERE ViewID=@viewid)
BEGIN
	RAISERROR('CreateJobObjectFromMonitoringPolicy: invalid viewid %d',18,-1,@viewid)
	RETURN -1
END

IF NOT EXISTS (SELECT ObjID FROM dbo.Object (NOLOCK) WHERE ObjID=@machobjid AND Status&0x08000000=0)
BEGIN
	RAISERROR('CreateJobObjectFromMonitoringPolicy: invalid machineobjid %d',18,-1,@machobjid)
	RETURN -1
END

CREATE TABLE #otID (
	TypeID int NOT NULL ,
	Platform int NOT NULL
	)

SELECT @status = A.Status
	FROM dbo.KS A, dbo.Job B
	WHERE A.Name = B.KSName
	AND A.VersID = B.VersID
	AND B.JobID = @jobid
	AND B.Status&0x08000000 = 0
IF (@@ERROR<>0)
BEGIN
	RAISERROR('CreateJobObjectFromMonitoringPolicy: Failed to retrieve @status from KS for ChildJobID = %d', 18,-1, @jobid)
	RETURN -1
END

INSERT #otID (TypeID, Platform) 
	SELECT DISTINCT A.TypeID , B.Platform 
	FROM dbo.KS_ObjectType A, dbo.KS B, dbo.Job C
	WHERE B.Name = C.KSName
	AND B.VersID = C.VersID
	AND C.JobID = @jobid
	AND C.Status&0x08000000 = 0
	AND B.KSID = A.KSID

IF (@@ERROR<>0)
BEGIN
	RAISERROR('CreateJobObjectFromMonitoringPolicy: Failed to insert into #otID', 18,-1)
	RETURN -1
END

BEGIN TRANSACTION CreateJobObjectFromMP
SAVE TRANSACTION CreateJobObjectFromMP

DELETE dbo.JobObject WHERE JobID = @jobid
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION CreateJobObjectFromMP
	COMMIT TRANSACTION CreateJobObjectFromMP
	RAISERROR('CreateJobObjectFromMonitoringPolicy: Failed to delete from JobObject, JobID = %d', 18,-1, @jobid)
	RETURN -1
END

DELETE #tmp_ViewHierarchy WHERE ObjID IN (SELECT ObjID FROM Object Where Status  & 0x08000000 = 0x08000000)

INSERT dbo.JobObject (JobID, TargetObjID, ModificationTime, RootSrvObjID, Status)
	SELECT DISTINCT @jobid, VH.ObjID, @mt, VH.RootSrvObjID, VH.Status
	FROM #tmp_ViewHierarchy VH (NOLOCK), #otID OT
	WHERE VH.RootMachineObjID = @machobjid
	AND VH.TypeID = OT.TypeID
	AND ((VH.Platform & OT.Platform) <> 0 OR (OT.Platform = -1)) 

IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION CreateJobObjectFromMP
	COMMIT TRANSACTION CreateJobObjectFromMP
	RAISERROR('CreateJobObjectFromMonitoringPolicy: Error inserting into dbo.JobObject', 18,-1)
	RETURN -1
END

IF (@status & 0x00200000 = 0x00200000) 
BEGIN	
	DECLARE @parentjobid int
	SELECT @parentjobid = ParentJobID FROM dbo.Job WHERE JobID = @jobid AND Status&0x08000000 = 0
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION CreateJobObjectFromMP
		COMMIT TRANSACTION CreateJobObjectFromMP
		RAISERROR('CreateJobObjectFromMonitoringPolicy: Error retrieving ParenJobID for JobID = %d', 18,-1, @jobid)
		RETURN -1
	END
	CREATE TABLE #childjobs (JobID int)
	CREATE TABLE #jobobject (TargetObjID int, RootSrvObjID int)
	INSERT #childjobs SELECT DISTINCT JobID FROM dbo.Job WHERE ParentJobID = @parentjobid AND Status&0x08000000=0
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION CreateJobObjectFromMP
		COMMIT TRANSACTION CreateJobObjectFromMP
		RAISERROR('CreateJobObjectFromMonitoringPolicy: Error populating #childjobs for ParentJobID = %d', 18,-1, @parentjobid)
		RETURN -1
	END
	INSERT #jobobject (TargetObjID, RootSrvObjID)
		SELECT DISTINCT A.TargetObjID, A.RootSrvObjID
		FROM dbo.JobObject A, #childjobs B
		WHERE A.JobID = B.JobID
		AND A.Status&0x08000000 = 0
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION CreateJobObjectFromMP
		COMMIT TRANSACTION CreateJobObjectFromMP
		RAISERROR('CreateJobObjectFromMonitoringPolicy: Error inserting into #jobobject', 18,-1)
		RETURN -1
	END

	DELETE dbo.JobObject

		FROM dbo.JobObject A, #childjobs B
		WHERE A.JobID = B.JobID
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION CreateJobObjectFromMP
		COMMIT TRANSACTION CreateJobObjectFromMP
		RAISERROR('CreateJobObjectFromMonitoringPolicy: Error deleting from dbo.JobObject', 18,-1)
		RETURN -1
	END

	INSERT dbo.JobObject (JobID, TargetObjID, ModificationTime, RootSrvObjID, Status)
		SELECT DISTINCT A.JobID, B.TargetObjID, @mt, B.RootSrvObjID, 0
		FROM #childjobs A, #jobobject B
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION CreateJobObjectFromMP
		COMMIT TRANSACTION CreateJobObjectFromMP
		RAISERROR('CreateJobObjectFromMonitoringPolicy: Error inserting into dbo.JobObject (2)', 18,-1)
		RETURN -1
	END
END
COMMIT TRANSACTION CreateJobObjectFromMP
RETURN 0


GO


