IF OBJECT_ID ( 'dbo.UpholdMPForNewMP', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpholdMPForNewMP]
GO


CREATE PROCEDURE [dbo].[UpholdMPForNewMP]
@fromms int = 0
WITH ENCRYPTION
AS
if(@fromms <> 1)
begin
 return 0
end

SET NOCOUNT ON
/* SP only handles cases where there is a new MP */
/* only when VHModificationTime for a MP = 0 		*/ 
/* steps: 1) make sure things are as they seem 	*/
/* 2) create tmpViewH for these 		 */
/* 3) identify the relevant parents 		 */
/* 3) create children jobs for these 		*/

--print ' Am in the UpholdMPForNEW MP ' 

DECLARE @mt int, @pidx int, @stime int, @rc int
CREATE TABLE #mpTemp (
	MonitoringPolicyID int,
	ViewID int,
	ObjID int,
	VirtualKSID int
	)
INSERT #mpTemp (MonitoringPolicyID, ViewID, ObjID, VirtualKSID)
	SELECT MonitoringPolicyID, ViewID, ObjID, VirtualKSID 
	FROM dbo.MonitoringPolicy (NOLOCK)
	WHERE VHModificationTime < 2
IF (@@ROWCOUNT = 0)
BEGIN
	RETURN 0
END

CREATE TABLE #tmp_ViewHierarchy (
	ViewID int NOT NULL,
	ObjID int NOT NULL,
	ParentObjID int NULL,
	IconID int NULL,
	ModificationTime int NOT NULL,
	Status int NULL,
	Platform int NOT NULL, 
	RootMachineObjID int NULL,
	RootSrvObjID int NULL,
	TypeID int NULL
	)

CREATE TABLE #tmp_ParentJobID(
	ParentJobID int NULL
	)

EXEC master..nq_time @mt output
EXEC master..nqp_sp_try 'UpholdMPForNewMP', @pidx output, @stime output

DECLARE @viewid int, @groupobjid int, @vksid int, @counter int, @parentjobid int, @machineobjid int
DECLARE newMP_cursor_VH CURSOR FOR 
	SELECT DISTINCT ObjID FROM #mpTemp 
OPEN newMP_cursor_VH
FETCH NEXT FROM newMP_cursor_VH INTO @groupobjid
WHILE (@@FETCH_STATUS = 0)
BEGIN
-- will be making the #tmpViewH for the objid and proceed to populate the children jobs later
	TRUNCATE TABLE #tmp_ViewHierarchy
	EXEC @rc = dbo.CreatePartialViewHierarchy @groupobjid
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL) OR
		NOT EXISTS (SELECT * FROM #tmp_ViewHierarchy) 
	BEGIN
		DEALLOCATE newMP_cursor_VH
		exec master..nqp_sp_done @pidx, @stime
		RETURN 0
	END
-- now I need to get all the parentjob id's for these children
	TRUNCATE TABLE #tmp_ParentJobID
	INSERT #tmp_ParentJobID (ParentJobID)
		SELECT DISTINCT A.JobID 
		FROM dbo.Job A (NOLOCK), dbo.VirtualJob B(NOLOCK), #mpTemp C
		WHERE C.ObjID = @groupobjid
		AND C.MonitoringPolicyID = B.MonitoringPolicyID
		AND B.VirtualJobID = A.VirtualJobID
		AND A.ParentJobID IS NULL
	IF (@@ERROR <> 0) 
	BEGIN
		DEALLOCATE newMP_cursor_VH
		exec master..nqp_sp_error @pidx
		RAISERROR('UpholdMPForNewMP: Failed to insert into #tmp_ParentJobID for ObjID = %d', 10,-1, @groupobjid)
		RETURN -1
	END
	SELECT @counter = COUNT(*) FROM #tmp_ParentJobID
	WHILE (@counter>0)
	BEGIN
		SET ROWCOUNT 1
		SELECT @parentjobid = ParentJobID FROM #tmp_ParentJobID
		SET ROWCOUNT 0
		DECLARE newMP_cursor_ParentJob CURSOR FOR
			SELECT DISTINCT RootMachineObjID FROM #tmp_ViewHierarchy
		OPEN newMP_cursor_ParentJob
		FETCH NEXT FROM newMP_cursor_ParentJob INTO @machineobjid
		WHILE (@@FETCH_STATUS = 0)
		BEGIN
-- create the children for all
			EXEC @rc = dbo.UpholdMPSubCreateChildJob @machineobjid, @parentjobid, 1
			IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
			BEGIN
				DEALLOCATE newMP_cursor_ParentJob
				DEALLOCATE newMP_cursor_VH
				exec master..nqp_sp_error @pidx
				RAISERROR('UpholdMPForNewMP: Failed to exec UpholdMPSubCreateChildJob', 10,-1)
				RETURN -1
			END
			FETCH NEXT FROM newMP_cursor_ParentJob INTO @machineobjid
		END
		DEALLOCATE newMP_cursor_ParentJob
-- this parent is done so delete
		DELETE #tmp_ParentJobID 
			WHERE ParentJobID = @parentjobid
		IF (@@ERROR <> 0) 
		BEGIN
			DEALLOCATE newMP_cursor_ParentJob
			DEALLOCATE newMP_cursor_VH
			exec master..nqp_sp_error @pidx
			RAISERROR('UpholdMPForNewMP: Failed to exec UpholdMPSubCreateChildJob', 10,-1)
			RETURN -1
		END
		SELECT @counter = COUNT(*) FROM #tmp_ParentJobID
	END
	FETCH NEXT FROM newMP_cursor_VH INTO @groupobjid
END
DEALLOCATE newMP_cursor_VH

UPDATE dbo.MonitoringPolicy
	SET VHModificationTime = @mt
	WHERE MonitoringPolicyID IN (SELECT MonitoringPolicyID FROM #mpTemp)
IF (@@ERROR <> 0) 
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('UpholdMPForNewMP: Failed to update VHModificationTime', 10,-1)
	RETURN -1
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


