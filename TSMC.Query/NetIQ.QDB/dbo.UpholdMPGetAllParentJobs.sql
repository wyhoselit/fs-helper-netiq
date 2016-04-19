IF OBJECT_ID ( 'dbo.UpholdMPGetAllParentJobs', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpholdMPGetAllParentJobs]
GO


CREATE PROCEDURE [dbo].[UpholdMPGetAllParentJobs] @viewid int, @objid int
WITH ENCRYPTION
AS

SET NOCOUNT ON

/***********************************************/
/* this will provide all the parent jobs for a */
/* given viewID and objID this is an actual MC */
/* used by many different SPs to upholdMP 		 */
/* caller must provide the temporary table 		*/
/***********************************************/
/*
CREATE TABLE #pJobs (
	ParentJobID int,
	KSName varchar(256), 
	Status int NULL -- "-1" means delete, "1" means add, if any others, the OK
)
*/
-- first identify the parent objid (first group)
-- then go up the ladder until you reach the top
-- make a list of these objects 
-- check against the MP
-- check against the VirtualJob
-- check against the Job
-- check against repetitiveness
-- populate the table 

CREATE TABLE #w_pJobs (
	ParentJobID int,
	KSName varchar(256), 
	Status int NULL -- "-1" means delete, "1" means add, if any others, the OK
	)

DECLARE @mt int, @pidx int, @stime int, @rc int
DECLARE @current_id int, @parent_id int, @machineobjid int, @typeid int, @isMultInst bit, @joExists bit, @otherJoExists bit
DECLARE @vksid int

EXEC master..nq_time @mt output
EXEC master..nqp_sp_try 'UpholdMPGetAllParentJobs', @pidx output, @stime output


CREATE TABLE #tmp_groups (
	GroupObjID int
	)
SET @current_id = @objid 
SELECT @parent_id = ParentObjID 
	FROM dbo.ViewHierarchy (NOLOCK)
	WHERE ViewID = @viewid
	AND ObjID = @current_id 
	AND Status & 0x08000000 = 0 -- not deleted machines
WHILE (@parent_id IS NOT NULL)
BEGIN
	INSERT #tmp_groups (GroupObjID)
		VALUES (@parent_id)
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('UpholdMPGetAllParentJobs: Failed to insert into #tmp_groups for ID = %d', 10, -1, @objid)
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
	SET @current_id = @parent_id
	SET @parent_id = NULL
	SELECT @parent_id = ParentObjID 
		FROM dbo.ViewHierarchy (NOLOCK)
		WHERE ViewID = @viewid
		AND ObjID = @current_id 
END

--print '	in UpholdMPGetAllParentJobs'
--print '		all from #tmp_groups'  select * from #tmp_groups

-- now we have a list of Groups and viewID
DELETE #tmp_groups
	WHERE GroupObjID NOT IN (SELECT ObjID FROM dbo.MonitoringPolicy(NOLOCK))
IF (@@ERROR<>0)
BEGIN
	RAISERROR('UpholdMPGetAllParentJobs: Failed to delete from #tmp_groups for ID = %d', 10, -1, @objid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

-- there is some MPs.  Need to get the parent jobs
CREATE TABLE #vJobs(
	VirtualJobID int
	)
CREATE TABLE #w_cJobs (
	ParentJobID int,
	JobID int,
	KSName varchar(256)
	)
-- just to make it a little faster
INSERT #vJobs (VirtualJobID)
	SELECT DISTINCT VirtualJobID
	FROM #tmp_groups A, dbo.MonitoringPolicy B(NOLOCK), dbo.VirtualJob C(NOLOCK)
	WHERE A.GroupObjID = B.ObjID
	AND B.ViewID = @viewid
	AND B.MonitoringPolicyID = C.MonitoringPolicyID
IF (@@ERROR<>0)
BEGIN
	RAISERROR('UpholdMPGetAllParentJobs: Failed to insert into #vJobs for ID = %d', 10, -1, @objid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

-- get an ideal list of all the parent jobs that it should be in
INSERT #w_pJobs (ParentJobID, KSName)
	SELECT DISTINCT JobID, KSName
	FROM dbo.Job (NOLOCK)
	WHERE VirtualJobID in (SELECT VirtualJobID FROM #vJobs)
	AND ParentJobID IS NULL
IF (@@ERROR<>0)
BEGIN
	RAISERROR('UpholdMPGetAllParentJobs: Failed to insert into #w_pJobs for ID = %d', 10, -1, @objid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

--print '		first #w_pJobs, this is ideal Parents'  select * from #w_pJobs

-- now get a current list of the parent jobs
SELECT @machineobjid = RootMachineObjID, @typeid = TypeID
	FROM dbo.Object (NOLOCK)
	WHERE ObjID = @objid 
IF (@@ERROR<>0) OR (@machineobjid IS NULL) 
BEGIN
	RAISERROR('UpholdMPGetAllParentJobs: Invalid RootMachineObjID for ObjID = %d', 10, -1, @objid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

TRUNCATE TABLE #vJobs
INSERT #vJobs (VirtualJobID)

	SELECT DISTINCT A.VirtualJobID
	FROM dbo.VirtualJob A(NOLOCK), dbo.MonitoringPolicy B(NOLOCK)
	WHERE B.ViewID = @viewid
	AND A.MonitoringPolicyID = B.MonitoringPolicyID
IF (@@ERROR<>0)
BEGIN
	RAISERROR('UpholdMPGetAllParentJobs: Failed to insert into #vJobs (2) for ID = %d', 10, -1, @objid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

INSERT #w_cJobs (ParentJobID, KSName, JobID)
	SELECT ParentJobID, KSName, JobID
	FROM dbo.Job (NOLOCK)
	WHERE VirtualJobID in (SELECT VirtualJobID FROM #vJobs)
	AND Status & 0x08000000 = 0
	AND ParentJobID IS NOT NULL
	AND MachineObjID = @machineobjid
IF (@@ERROR<>0) OR (@machineobjid IS NULL) 
BEGIN
	RAISERROR('UpholdMPGetAllParentJobs: Failed to insert #w_cJobs for ObjID = %d', 10, -1, @objid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

--print '		first #w_cJobs, this is current Childrens'  select * from #w_cJobs

-- marking thing for job deletion
INSERT #w_pJobs (ParentJobID, KSName, Status)
	SELECT DISTINCT ParentJobID, KSName, -1
	FROM #w_cJobs
	WHERE ParentJobID NOT IN (SELECT ParentJobID FROM #w_pJobs)
IF (@@ERROR<>0) 
BEGIN
	RAISERROR('UpholdMPGetAllParentJobs: Failed to insert #w_pJobs (delete) for ObjID = %d', 10, -1, @objid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END
-- marking thing for job Creation
UPDATE #w_pJobs 
	SET Status = 1
	WHERE ParentJobID NOT IN (SELECT ParentJobID FROM #w_cJobs)
IF (@@ERROR<>0) 
BEGIN
	RAISERROR('UpholdMPGetAllParentJobs: Failed to Update #w_pJobs (insert) for ObjID = %d', 10, -1, @objid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

--print '		final #w_pJobs, this is current parents'  select * from #w_pJobs

IF EXISTS (SELECT 1 FROM dbo.Object A, dbo.ViewHierarchy B WHERE A.TypeID = @typeid AND A.RootMachineObjID = @machineobjid AND A.ObjID <> @objid AND B.ViewID = @viewid AND B.ObjID = A.ObjID)
-- means that there are multiple rootservers that need to be addressed.
	SET @isMultInst = 1
ELSE
	SET @isMultInst = 0

IF (@isMultInst = 1)
BEGIN
--print '		multiple instances!' 
-- see if the related job has another root server item attached.
-- if there is another root server, then remove from consideration but also remove the existing root server objects
-- and then restart the job

/*
	UPDATE dbo.Object
	 SET Status = Status|0x10000000
	  WHERE ObjID = @machineobjid

	SELECT @maxVHModTime = MAX(VHModificationTime)
		FROM dbo.MonitoringPolicy(NOLOCK)

	UPDATE A
	 SET ModificationTime = @maxVHModTime + 1
	  FROM dbo.ViewHierarchy A, dbo.Object B
	   WHERE A.ViewID = @viewid 
	   AND A.ObjID = B.ObjID
	   AND B.RootSrvObjID = @objid
*/

-- first handle the case where we need to remove the serverinstance for the job
	DECLARE removeinst_cursor CURSOR FOR
		SELECT DISTINCT A.JobID, A.ParentJobID FROM #w_cJobs A, #w_pJobs B WHERE A.ParentJobID = B.ParentJobID AND B.Status = -1
	OPEN removeinst_cursor 
	FETCH NEXT FROM removeinst_cursor INTO @current_id , @parent_id -- note the reuse of @current_id, @parent_id
	WHILE (@@FETCH_STATUS = 0)
	BEGIN
		SET @joExists = 0
		SET @otherJoExists = 0
-- if the current job (to be deleted) is NOT on for the root server then remove the entry from the #w_pJobs: don't do anything else
-- if the current job (to be deleted) IS on for the root server AND is the ONLY rootserver then do not touch the #w_pJobs
-- if the current job (to be deleted) IS on for the root server AND is NOT the ONLY rootserver then 
-- 1) remove the entry from the #w_pJobs 2) delete entry from the JobObject and 3) restart the job
		IF EXISTS (SELECT 1 FROM dbo.JobObject WHERE JobID = @current_id AND RootSrvObjID = @objid AND Status&0x08000000 <> 0x08000000)
			SET @joExists = 1
		ELSE
			SET @joExists = 0
		IF EXISTS (SELECT 1 FROM dbo.JobObject WHERE JobID = @current_id AND RootSrvObjID <> @objid AND Status&0x08000000 <> 0x08000000)
			SET @otherJoExists = 1
		ELSE
			SET @otherJoExists = 0

--print ' ' SELECT CASE WHEN @joExists = 1 then 'JobObject EXISTS' else 'JobObject DOES NOT EXIST' END JobObject, CASE WHEN @otherJoExists = 1 then 'Other JO EXISTS' else 'Other JO DOES NOT EXIST' END OtherObject
		
		IF (@otherJoExists = 1)
		BEGIN
-- if other jobObject exists (from other RootServer) then don't remove the Job: do alter if needed
			DELETE #w_pJobs
			 WHERE ParentJobID = @parent_id
			IF (@joExists = 1)
			BEGIN
-- if this RootSrvObjID exists for this job, then remove it.
				UPDATE A
				 SET JobCount = CASE WHEN JobCount<=0 THEN 0 ELSE JobCount - 1 END
				  FROM dbo.Object A, dbo.JobObject B, dbo.Job C
				   WHERE C.JobID = @current_id
				   AND C.Status & 0x08000001 = 0x1
				   AND C.JobID = B.JobID
				   AND B.Status & 0x08000000 = 0
				   AND B.RootSrvObjID = @objid
				   AND C.Status & 0x08000000 = 0
				   AND B.TargetObjID = A.ObjID

				DELETE dbo.JobObject
				 WHERE JobID = @current_id
				  AND RootSrvObjID = @objid
	
				UPDATE dbo.Job
				 SET Status = CASE WHEN Status & 0x1 = 0x1 THEN (Status & 0xFFFF8000) | 0x10000008 ELSE Status END
				  WHERE JobID = @current_id
			END		
-- else is that there is no RootSrvObjID for This job/object so do nothing
		END
-- else is that there is no other JobObject (root server) which exists, so do nothing (meaning we will delete the job)
		FETCH NEXT FROM removeinst_cursor INTO @current_id , @parent_id -- note the reuse of @current_id, @parent_id
	END
	DEALLOCATE removeinst_cursor

-- next handle the case when we need to update the existing jobs to handle new instances of servers
	DECLARE insertinst_cursor CURSOR FOR
		SELECT DISTINCT A.JobID, A.ParentJobID FROM #w_cJobs A, #w_pJobs B WHERE A.ParentJobID = B.ParentJobID AND B.Status IS NULL
	OPEN insertinst_cursor 
	FETCH NEXT FROM insertinst_cursor INTO @current_id , @parent_id -- note the reuse of @current_id, @parent_id
	WHILE (@@FETCH_STATUS = 0)
	BEGIN
-- if the job/rootsrv exists then don't do anything
-- if the job/rootsrv does not exist then add into it
		IF NOT EXISTS (SELECT 1 FROM dbo.JobObject WHERE JobID = @current_id AND RootSrvObjID = @objid AND Status&0x08000000 <> 0x08000000)
		BEGIN
-- first update the JobObject count			
			UPDATE A
			 SET JobCount = CASE WHEN JobCount<=0 THEN 0 ELSE JobCount - 1 END
			  FROM dbo.Object A, dbo.JobObject B, dbo.Job C
			   WHERE C.JobID = @current_id
			   AND C.Status & 0x08000001 = 0x1
			   AND C.JobID = B.JobID
			   AND B.Status & 0x08000000 = 0
			   AND B.RootSrvObjID = @objid
			   AND C.Status & 0x08000000 = 0
			   AND B.TargetObjID = A.ObjID

			DELETE dbo.JobObject
			 WHERE JobID = @current_id
			 AND RootSrvObjID = @objid

			SELECT @vksid = MAX(VirtualKSID) 
			 FROM dbo.Job A, dbo.VirtualKS B
			  WHERE A.JobID = @current_id
			  AND A.KSName = B.Name

--print 'results into JobObject'		 SELECT DISTINCT @current_id JobID, A.ObjID ObjID, @mt ModificationTime , @objid RootSrvObjID, 0 Status			  FROM dbo.Object A, dbo.VirtualKS_ObjectType B, dbo.ViewHierarchy C			   WHERE A.ObjID = C.ObjID			   AND C.ViewID = @viewid			   AND B.VirtualKSID = @vksid			   AND A.RootSrvObjID = @objid			   AND A.TypeID = B.TypeID			   AND C.Status & 0x08000000 = 0 			   AND A.Status & 0x08000000 = 0 

			INSERT dbo.JobObject (JobID, TargetObjID, ModificationTime, RootSrvObjID, Status)
			 SELECT DISTINCT @current_id, A.ObjID, @mt, @objid, 0
			  FROM dbo.Object A, dbo.VirtualKS_ObjectType B, dbo.ViewHierarchy C
			   WHERE A.ObjID = C.ObjID
			   AND C.ViewID = @viewid
			   AND B.VirtualKSID = @vksid
			   AND A.RootSrvObjID = @objid
			   AND A.TypeID = B.TypeID
			   AND C.Status & 0x08000000 = 0 
			   AND A.Status & 0x08000000 = 0 

			UPDATE dbo.Job
			 SET Status = CASE WHEN Status & 0x1 = 0x1 THEN (Status & 0xFFFF8000) | 0x10000008 ELSE Status END
			  WHERE JobID = @current_id
			
		END
-- else is that there is no other JobObject (root server) which exists, so do nothing (meaning we will delete the job)
		FETCH NEXT FROM insertinst_cursor INTO @current_id , @parent_id -- note the reuse of @current_id, @parent_id
	END
	DEALLOCATE insertinst_cursor
END

INSERT #pJobs (ParentJobID, KSName, Status)
	SELECT ParentJobID, KSName, Status
	FROM #w_pJobs
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


