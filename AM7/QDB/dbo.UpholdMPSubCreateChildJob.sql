IF OBJECT_ID ( 'dbo.UpholdMPSubCreateChildJob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpholdMPSubCreateChildJob]
GO


CREATE PROCEDURE [dbo].[UpholdMPSubCreateChildJob] @machineobjid int, @parentjobid int,@fromms int = 0
WITH ENCRYPTION
AS
if(@fromms <> 1)
begin
	return 0
end

SET NOCOUNT ON
-- First a quick check to see if there already is a non-deleted childjob for this MachineObjID
-- which is part of MP.  If so, then just exit
--print '		in UpholdMPSubCreateChildJob' 

IF EXISTS (
	SELECT JobID 
	FROM dbo.Job(NOLOCK)
	WHERE ParentJobID = @parentjobid 
	AND MachineObjID = @machineobjid
	AND Status & 0x48000000 = 0x40000000
	AND VirtualJobID IS NOT NULL
	)
BEGIN
	RETURN 0
END
-- next if there is already a child job under this parent job with
-- the same MachineObjID, but is not part of MP 
-- then we should just delete this one; ignore the fact that we should just mark for later deletion
-- This is to ensure only one child/machine per parent
-- tt Eng172733 : except for jobs that are running for a Virtual machine, there should be one job per MachineobjID and NodeID combination 

IF EXISTS (
	SELECT JobID 
	FROM dbo.Job(NOLOCK) 
	WHERE ParentJobID = @parentjobid 
	AND MachineObjID = @machineobjid
	And NodeID IS NULL -- ???
	AND Status & 0x08000000 = 0
	)
BEGIN
	BEGIN TRANSACTION UpholdMPSubCreateChildJob_Delete
	SAVE TRANSACTION UpholdMPSubCreateChildJob_Delete

	DECLARE @w_j_status INT, @w_cj_id INT, @w_rc INT
	DECLARE del_cursor CURSOR FOR
		SELECT JobID, Status FROM dbo.Job (NOLOCK) WHERE ParentJobID = @parentjobid AND MachineObjID = @machineobjid AND Status & 0x08000000 = 0 And NodeID IS NULL -- ???
	OPEN del_cursor
	FETCH NEXT FROM del_cursor INTO @w_cj_id, @w_j_status 
	WHILE (@@FETCH_STATUS =0)
	BEGIN
		IF (@w_j_status & 0xFF = 1)
		BEGIN		-- this means that we update the job count
			EXEC @w_rc = dbo.UpdateJobCountEx @w_cj_id, -1
			IF (@@ERROR<>0 OR @w_rc<>0 OR @w_rc IS NULL)
			BEGIN
				DEALLOCATE del_cursor
				ROLLBACK TRANSACTION UpholdMPSubCreateChildJob_Delete
				COMMIT TRANSACTION UpholdMPSubCreateChildJob_Delete
				RAISERROR('UpholdMPSubCreateChildJob: Failed to update JobCount for existent JobID = %d', 10, -1, @w_cj_id)
				RETURN -1
			END

		END
		UPDATE dbo.Job
			SET Status = 0x4
			WHERE JobID = @w_cj_id 
		IF (@@ERROR<>0)
		BEGIN
			DEALLOCATE del_cursor
			ROLLBACK TRANSACTION UpholdMPSubCreateChildJob_Delete
			COMMIT TRANSACTION UpholdMPSubCreateChildJob_Delete
			RAISERROR('UpholdMPSubCreateChildJob: Failed mark existent JobID = %d as STOPPED', 10, -1, @w_cj_id)
			RETURN -1
		END
		EXEC @w_rc = dbo.DeleteJob @w_cj_id, NULL, NULL, 1 
		IF (@@ERROR<>0 OR @w_rc<>0 OR @w_rc IS NULL)
		BEGIN
			DEALLOCATE del_cursor
			ROLLBACK TRANSACTION UpholdMPSubCreateChildJob_Delete
			COMMIT TRANSACTION UpholdMPSubCreateChildJob_Delete
			RAISERROR('UpholdMPSubCreateChildJob: Failed to execute DeleteJob for existent JobID = %d', 10, -1, @w_cj_id)
			RETURN -1
		END
		FETCH NEXT FROM del_cursor INTO @w_cj_id, @w_j_status 
	END
	DEALLOCATE del_cursor
	COMMIT TRANSACTION UpholdMPSubCreateChildJob_Delete
END

-- I will just not create the needed child job if it is not necessary to do so
-- this is for multiplicity issues
DECLARE @w_viewid int, @ksname varchar(255)
SELECT @w_viewid = A.ViewID , @ksname = C.KSName
	FROM dbo.MonitoringPolicy A(NOLOCK), dbo.VirtualJob B(NOLOCK), dbo.Job C(NOLOCK)
	WHERE C.JobID = @parentjobid
	AND C.VirtualJobID = B.VirtualJobID
	AND B.MonitoringPolicyID = A.MonitoringPolicyID

CREATE TABLE #vJobID (
	VirtualJobID int
	)


--print 'current #tmp_viewHierarchy'  select * from #tmp_viewhierarchy

INSERT #vJobID (VirtualJobID)
	SELECT DISTINCT A.VirtualJobID
	FROM dbo.VirtualJob A (NOLOCK), dbo.MonitoringPolicy B (NOLOCK)
	WHERE B.ViewID = @w_viewid
	AND B.MonitoringPolicyID = A.MonitoringPolicyID
IF EXISTS (
	SELECT B.JobID 
	FROM #vJobID A, dbo.Job B (NOLOCK), dbo.JobObject C (NOLOCK), #tmp_ViewHierarchy D
	WHERE A.VirtualJobID = B.VirtualJobID
	AND B.KSName = @ksname
	AND B.Status & 0x08000000 = 0
	AND B.MachineObjID = @machineobjid
	AND B.ParentJobID IS NOT NULL
	AND B.JobID = C.JobID
	AND C.RootSrvObjID = D.RootSrvObjID
	)
BEGIN
	RETURN 0
END

DECLARE @mt int, @pidx int, @stime int
EXEC master..nq_time @mt output
EXEC master..nqp_sp_try 'UpholdMPSubCreateChildJob', @pidx output, @stime output

DECLARE @rc int, @viewid int

BEGIN TRANSACTION UpholdMPSubCreateChildJob
SAVE TRANSACTION UpholdMPSubCreateChildJob

DECLARE @versid INT

SELECT @versid = VersID FROM dbo.MCVersLang (NOLOCK) WHERE MCMachineObjID = @machineobjid
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION UpholdMPSubCreateChildJob
	COMMIT TRANSACTION UpholdMPSubCreateChildJob
	RAISERROR('UpholdMPSubCreateChildJob: Error in retrieving VersID for MCMachineObjID = %d', 10, -1, @machineobjid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END
IF (@versid IS NULL)
	SELECT @versid = MAX(VersID) FROM dbo.MCVersLang (NOLOCK)
SET ROWCOUNT 1
SELECT @viewid = ViewID FROM #tmp_ViewHierarchy
IF (@@ERROR<>0)
	SET @viewid = 0
SET ROWCOUNT 0

--print '		execute dbo.CreateChildJobFromParent @parentjobid, @versid, @machineobjid, @viewid'  select @parentjobid ParentJobID, @versid VersID, @machineobjid MachineObjID, @viewid ViewID
-- Eng172733 : if the object is a vM then create multiple child jobs
/*IF EXISTS (Select * From dbo.Object O, dbo.fnListAllMachineType(2) f Where O.TypeID = f.TypeID and ObjID = @machineobjid)
Begin
	--print 'create child jobs for each node'
	Declare @jobid_ret int
	EXEC @rc = dbo.CreateChildJob @jobid_ret output,@parentjobid, @machineobjid, @viewid, 2, @versid
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION UpholdMPSubCreateChildJob
		COMMIT TRANSACTION UpholdMPSubCreateChildJob
		RAISERROR('UpholdMPSubCreateChildJob: Failed update #model_job for IsPresentJob flag', 10, -1)
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
End
ELSE*/
Begin
--	print 'create child jobs for machine only'
EXEC @rc = dbo.CreateChildJobFromParent @parentjobid, @versid, @machineobjid, @viewid
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION UpholdMPSubCreateChildJob
	COMMIT TRANSACTION UpholdMPSubCreateChildJob
	RAISERROR('UpholdMPSubCreateChildJob: Failed update #model_job for IsPresentJob flag', 10, -1)
	exec master..nqp_sp_error @pidx
	RETURN -1
END
End

UPDATE dbo.Job
	SET Status = ((Status | 0x40000000) & 0xFFFFFF00)  -- marking as a MonitoringPolicy Job and set Ready state
	WHERE ParentJobID = @parentjobid	
	AND MachineObjID = @machineobjid
	AND Status & 0x08000000 = 0 
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION UpholdMPSubCreateChildJob
	COMMIT TRANSACTION UpholdMPSubCreateChildJob
	RAISERROR('UpholdMPSubCreateChildJob: Error while marking the ChildrenJob with ParentJobID = %d as a MonitoringPolicy', 10,-1, @parentjobid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END
IF EXISTS (SELECT * FROM dbo.Job (NOLOCK) WHERE ParentJobID = @parentjobid AND (Status & 0x08000000) <> 0x08000000)
BEGIN
	UPDATE dbo.Job
		SET Status = CASE WHEN (Status & 0x08000000) = 0x08000000 THEN Status ^ 0x08000000 ELSE Status END
		WHERE JobID = @parentjobid
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION UpholdMPSubCreateChildJob
		COMMIT TRANSACTION UpholdMPSubCreateChildJob
		RAISERROR('UpholdMPSubCreateChildJob: Failed to update parentjob with non-deleted status', 10, -1)
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
END

--ENG218931
IF EXISTS (SELECT 1 	FROM 	dbo.MonitoringPolicy MP	INNER JOIN dbo.Views Vw
			ON 	MP.ViewID = Vw.ViewID
			WHERE 	Vw.ViewID = @viewid
			AND	Vw.Name like '{%}')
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
			RAISERROR('UpholdMPSubCreateChildJob: failed to remove child jobs for deleted object.', 18, -1)
			RETURN -1
		END
	
		UPDATE 	dbo.Job 	SET Status = 1207961601 
		WHERE 	JobID IN (SELECT ParentJobID 	FROM Job WHERE ParentJobID is not null
			and Status & 0x08000000 = 0x08000000)
		AND 	JobID NOT IN (SELECT ParentJobID 	FROM Job WHERE ParentJobID is not null
			and Status & 0x08000000 = 0)
		IF (@@ERROR<>0)
		BEGIN 
			RAISERROR('UpholdMPSubCreateChildJob: failed to change status of parent jobs for deleted object.', 18, -1)
			RETURN -1
		END
	END
END


COMMIT TRANSACTION UpholdMPSubCreateChildJob
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


