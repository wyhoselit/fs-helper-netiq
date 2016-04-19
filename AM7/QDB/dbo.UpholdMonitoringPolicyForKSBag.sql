IF OBJECT_ID ( 'dbo.UpholdMonitoringPolicyForKSBag', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpholdMonitoringPolicyForKSBag]
GO


CREATE PROCEDURE [dbo].[UpholdMonitoringPolicyForKSBag] 
	@ksbagid int, @fromCreateMP int = 0
WITH ENCRYPTION
AS



	
	

	
	
	
	

	
	
	

	
	




DECLARE @pidx int, @stime int, @mt int
DECLARE @rc int
EXEC master..nq_time @mt output
BEGIN TRANSACTION UpholdMonitoringPolicyForKSBag
SAVE TRANSACTION UpholdMonitoringPolicyForKSBag
exec master..nqp_sp_try 'UpholdMonitoringPolicyForKSBag', @pidx output, @stime output



EXEC @rc = dbo.PolicyTable_Lock
IF (@@ERROR <> 0) OR (@rc <> 0)
BEGIN
	ROLLBACK TRANSACTION UpholdMonitoringPolicyForKSBag
	COMMIT TRANSACTION UpholdMonitoringPolicyForKSBag
	exec master..nqp_sp_error @pidx
	RAISERROR('UpholdMonitoringPolicyForKSBag: Error while obtaining locks', 10,-1)
	RETURN -1
END

CREATE TABLE #mp_memberks (
	MonitoringPolicyID int NOT NULL, 
	VirtualJobID int NOT NULL,
	MPKSRecordedModificationTime int NOT NULL,
	MemberKSID int NULL,
	MemberKSName varchar(256) NOT NULL,
	ActualKSModificationTime int NULL,
	ParentExists bit NOT NULL DEFAULT (0)
	)
CREATE TABLE #mp_parentjob (
	MonitoringPolicyID int NOT NULL, 
	VirtualJobID int NOT NULL,
	ParentJobID int NOT NULL,
	JobName varchar(256) NOT NULL,
	MemberKSExists bit NOT NULL DEFAULT (0)
	)

INSERT #mp_memberks (MonitoringPolicyID, VirtualJobID, MPKSRecordedModificationTime, MemberKSID, MemberKSName, ActualKSModificationTime)
	SELECT DISTINCT M.MonitoringPolicyID, V.VirtualJobID, M.KSModificationTime, K.VirtualKSID, K.Name AS KSName, K.ModificationTime
	FROM dbo.MonitoringPolicy M, dbo.VirtualJob V, dbo.VirtualKS K
	WHERE M.MonitoringPolicyID = V.MonitoringPolicyID 
	AND M.VirtualKSID = K.ParentVKSID
	AND M.VirtualKSID = @ksbagid
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION UpholdMonitoringPolicyForKSBag
	COMMIT TRANSACTION UpholdMonitoringPolicyForKSBag
	exec master..nqp_sp_error @pidx
	RAISERROR('UpholdMonitoringPolicyForKSBag: Error while inserting into #mp_memberks', 10,-1)
	RETURN -1
END
INSERT #mp_parentjob (MonitoringPolicyID, VirtualJobID, ParentJobID, JobName)
	SELECT DISTINCT M.MonitoringPolicyID, V.VirtualJobID, J.JobID, J.KSName 
	FROM dbo.MonitoringPolicy M, dbo.VirtualJob V, dbo.Job J 
	WHERE M.MonitoringPolicyID = V.MonitoringPolicyID 
	AND V.VirtualJobID = J.VirtualJobID
	AND J.ParentJobID IS NULL 
	AND M.VirtualKSID = @ksbagid
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION UpholdMonitoringPolicyForKSBag
	COMMIT TRANSACTION UpholdMonitoringPolicyForKSBag
	exec master..nqp_sp_error @pidx
	RAISERROR('UpholdMonitoringPolicyForKSBag: Error while inserting into #mp_parentjob', 10,-1)
	RETURN -1
END
UPDATE #mp_memberks
	SET ParentExists = 1
	FROM #mp_memberks A, #mp_parentjob B
	WHERE A.MonitoringPolicyID = B.MonitoringPolicyID 
	AND A.VirtualJobID = B.VirtualJobID
	AND A.MemberKSName = B.JobName
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION UpholdMonitoringPolicyForKSBag
	COMMIT TRANSACTION UpholdMonitoringPolicyForKSBag
	exec master..nqp_sp_error @pidx
	RAISERROR('UpholdMonitoringPolicyForKSBag: Error while updating #mp_memberks for ParentExists = 1', 10,-1)
	RETURN -1
END







DECLARE @parentjobid int
DECLARE @vksid int
DECLARE @vjobid int

DECLARE parentjob_cursor CURSOR FOR
	SELECT MemberKSID, VirtualJobID FROM #mp_memberks WHERE ParentExists = 0 
OPEN parentjob_cursor
FETCH NEXT FROM parentjob_cursor INTO @vksid, @vjobid
WHILE (@@FETCH_STATUS = 0)
BEGIN
	UPDATE A
		SET A.ModificationTime = @mt 
		FROM dbo.ViewHierarchy A, dbo.MonitoringPolicy B(NOLOCK), dbo.VirtualJob C (NOLOCK)
		WHERE C.VirtualJobID = @vjobid
		AND B.MonitoringPolicyID = C.MonitoringPolicyID	
		AND A.ViewID = B.ViewID
		AND A.ObjID = B.ObjID
	IF (@@ERROR <> 0)
	BEGIN
		DEALLOCATE parentjob_cursor
		ROLLBACK TRANSACTION UpholdMonitoringPolicyForKSBag
		COMMIT TRANSACTION UpholdMonitoringPolicyForKSBag
		exec master..nqp_sp_error @pidx
		RAISERROR('UpholdMonitoringPolicyForKSBag: Error while updating the ViewHierarchy modtime for ServerGroup objects in MonitoringPolicy', 10,-1)
		RETURN -1
	END




	SET @parentjobid = NULL
	EXEC @rc = dbo.CreateParentJobFromKS @vksid, @vjobid, @parentjobid OUTPUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		DEALLOCATE parentjob_cursor
		ROLLBACK TRANSACTION UpholdMonitoringPolicyForKSBag
		COMMIT TRANSACTION UpholdMonitoringPolicyForKSBag
		exec master..nqp_sp_error @pidx
		RAISERROR('UpholdMonitoringPolicyForKSBag: Error while executing CreateParentJobFromKS for VKSID = %d, VirtualJobID = %d', 10,-1, @vksid, @vjobid)
		RETURN -1
	END
	UPDATE dbo.Job
		
		SET Status = (Status | 0x48000000) 
		WHERE JobID = @parentjobid
	IF (@@ERROR <> 0)
	BEGIN
		DEALLOCATE parentjob_cursor
		ROLLBACK TRANSACTION UpholdMonitoringPolicyForKSBag
		COMMIT TRANSACTION UpholdMonitoringPolicyForKSBag
		exec master..nqp_sp_error @pidx
		RAISERROR('UpholdMonitoringPolicyForKSBag: Error while marking the ParentJobID = %d as a MonitoringPolicy', 10,-1, @parentjobid)
		RETURN -1
	END
	FETCH NEXT FROM parentjob_cursor INTO @vksid, @vjobid
END
DEALLOCATE parentjob_cursor

UPDATE #mp_parentjob
	SET MemberKSExists = 1 
	FROM #mp_parentjob A, #mp_memberks B
	WHERE A.MonitoringPolicyID = B.MonitoringPolicyID 
	AND A.VirtualJobID = B.VirtualJobID
	AND A.JobName = B.MemberKSName 
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION UpholdMonitoringPolicyForKSBag
	COMMIT TRANSACTION UpholdMonitoringPolicyForKSBag
	exec master..nqp_sp_error @pidx
	RAISERROR('UpholdMonitoringPolicyForKSBag: Error while updating #mp_parentjob for MemberKSExists = 1', 10,-1)
	RETURN -1
END
DECLARE @status int, @w_childjobid int
DECLARE memberks_cursor CURSOR FOR
	SELECT DISTINCT ParentJobID
	FROM #mp_parentjob 
	WHERE MemberKSExists = 0 
OPEN memberks_cursor
FETCH NEXT FROM memberks_cursor INTO @parentjobid
WHILE (@@FETCH_STATUS = 0)
BEGIN



	DECLARE delete_childjob_cursor CURSOR FOR
		SELECT JobID, Status FROM dbo.Job WHERE ParentJobID = @parentjobid AND Status & 0x08000000 = 0
	OPEN delete_childjob_cursor
	IF (@@ERROR<>0)
	BEGIN
		DEALLOCATE memberks_cursor
		ROLLBACK TRANSACTION UpholdMonitoringPolicyForKSBag
		COMMIT TRANSACTION UpholdMonitoringPolicyForKSBag
		exec master..nqp_sp_error @pidx
		RAISERROR('UpholdMonitoringPolicyForKSBag: Failed select JobID from Job; ParentJobID = %d', 10, -1, @parentjobid)
 		RETURN -1
	END
	FETCH NEXT FROM delete_childjob_cursor INTO @w_childjobid, @status
	WHILE (@@FETCH_STATUS = 0)
	BEGIN
		IF (@status&0x1 = 0x1)
		BEGIN
			EXEC @rc = dbo.UpdateJobCountEx @w_childjobid,-1
			IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
			BEGIN
				DEALLOCATE delete_childjob_cursor
				DEALLOCATE memberks_cursor
				ROLLBACK TRANSACTION UpholdMonitoringPolicyForKSBag
				COMMIT TRANSACTION UpholdMonitoringPolicyForKSBag
				exec master..nqp_sp_error @pidx
				RAISERROR('UpholdMonitoringPolicyForKSBag: Failed execute UpdateJobCountEx for the children of parentjob = %d', 10, -1, @parentjobid)
				RETURN -1
			END
			UPDATE dbo.Job
				
				SET Status = (Status & 0xBFFFF000)|0x108, VirtualJobID = NULL
				WHERE JobID = @w_childjobid
			IF (@@ERROR<>0)
			BEGIN
				DEALLOCATE delete_childjob_cursor
				DEALLOCATE memberks_cursor
				ROLLBACK TRANSACTION UpholdMonitoringPolicyForKSBag
				COMMIT TRANSACTION UpholdMonitoringPolicyForKSBag
				exec master..nqp_sp_error @pidx
				RAISERROR('UpholdMonitoringPolicyForKSBag: Failed mark JobID or ParentJobID = %d as pause-pending-to-be-deleted ', 10, -1, @parentjobid)
		 		RETURN -1
			END
		END
		ELSE   
		BEGIN
			UPDATE dbo.Job
				SET Status = Status & 0xBFFFFFFF, VirtualJobID = NULL
				WHERE JobID = @w_childjobid
			IF (@@ERROR<>0)
			BEGIN
				DEALLOCATE delete_childjob_cursor
				DEALLOCATE memberks_cursor
				ROLLBACK TRANSACTION UpholdMonitoringPolicyForKSBag
				COMMIT TRANSACTION UpholdMonitoringPolicyForKSBag
				exec master..nqp_sp_error @pidx
				RAISERROR('UpholdMonitoringPolicyForKSBag: Failed mark JobID or ParentJobID = %d as pause-pending-to-be-deleted ', 10, -1, @parentjobid)
		 		RETURN -1
			END
			EXEC @rc = dbo.DeleteJob @w_childjobid, NULL, NULL, 1
			IF (@rc <> 0)
			BEGIN
				DEALLOCATE delete_childjob_cursor
				DEALLOCATE memberks_cursor
				ROLLBACK TRANSACTION UpholdMonitoringPolicyForKSBag
				COMMIT TRANSACTION UpholdMonitoringPolicyForKSBag
				exec master..nqp_sp_error @pidx
				RAISERROR('UpholdMonitoringPolicyForKSBag: Failed to execute DeleteJob for JobID = %d', 10, -1, @w_childjobid)
				RETURN -1
			END
		END
		FETCH NEXT FROM delete_childjob_cursor INTO @w_childjobid, @status
	END
	DEALLOCATE delete_childjob_cursor

	UPDATE dbo.Job
		
		SET Status = Status & 0xBFFFFFFF, VirtualJobID = NULL
		WHERE JobID = @parentjobid 
		OR ParentJobID = @parentjobid 
	IF (@@ERROR<>0)
	BEGIN
		DEALLOCATE memberks_cursor
		ROLLBACK TRANSACTION UpholdMonitoringPolicyForKSBag
		COMMIT TRANSACTION UpholdMonitoringPolicyForKSBag
		exec master..nqp_sp_error @pidx
		RAISERROR('UpholdMonitoringPolicyForKSBag: Failed mark JobID or ParentJobID = %d as pause-pending-to-be-deleted ', 10, -1, @parentjobid)
 		RETURN -1
	END
	FETCH NEXT FROM memberks_cursor INTO @parentjobid
END
DEALLOCATE memberks_cursor



IF (@fromCreateMP = 1)
BEGIN
	
	GOTO done
END


DECLARE @mpid int
DECLARE propagate_cursor CURSOR FOR
	SELECT MemberKSID, MonitoringPolicyID FROM #mp_memberks WHERE MPKSRecordedModificationTime <= ActualKSModificationTime
OPEN propagate_cursor
FETCH NEXT FROM propagate_cursor into @vksid, @mpid
WHILE (@@FETCH_STATUS = 0)
BEGIN
	EXEC @rc = dbo.PropagateKS @vksid, 1, 1, 1, 1, 1, 1, NULL, 1  
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		DEALLOCATE propagate_cursor 
		ROLLBACK TRANSACTION UpholdMonitoringPolicyForKSBag
		COMMIT TRANSACTION UpholdMonitoringPolicyForKSBag
		exec master..nqp_sp_error @pidx
		RAISERROR('UpholdMonitoringPolicyForKSBag: Error while executing dbo.PropagateKS for VirtualKSID = @vksid', 10,-1, @vksid)
		RETURN -1
	END
	UPDATE dbo.MonitoringPolicy
		SET KSModificationTime = @mt
		WHERE MonitoringPolicyID = @mpid
	IF (@@ERROR <> 0)
	BEGIN
		DEALLOCATE propagate_cursor 
		ROLLBACK TRANSACTION UpholdMonitoringPolicyForKSBag
		COMMIT TRANSACTION UpholdMonitoringPolicyForKSBag
		exec master..nqp_sp_error @pidx
		RAISERROR('UpholdMonitoringPolicyForKSBag: Error updating KSModificationTime in MonitoringPolicy for ID = %d', 10,-1, @mpid)
		RETURN -1
	END
	FETCH NEXT FROM propagate_cursor into @vksid, @mpid
END

DEALLOCATE propagate_cursor 

done:
UPDATE dbo.MonitoringPolicy
	SET KSModificationTime = @mt
	WHERE VirtualKSID = @ksbagid
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION UpholdMonitoringPolicyForKSBag
	COMMIT TRANSACTION UpholdMonitoringPolicyForKSBag
	exec master..nqp_sp_error @pidx
	RAISERROR('UpholdMonitoringPolicyForKSBag: Failed to update VHModificationTime for KSBagID = %d', 10, -1, @ksbagid)
	RETURN -1
END
COMMIT TRANSACTION UpholdMonitoringPolicyForKSBag
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


