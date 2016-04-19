IF OBJECT_ID ( 'dbo.UpholdMonitoringPolicy', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpholdMonitoringPolicy]
GO


CREATE PROCEDURE [dbo].[UpholdMonitoringPolicy]
@fromms int = 0
WITH ENCRYPTION
AS
SET NOCOUNT ON
if(@fromms <> 1)
begin
	RETURN 0
end

DECLARE @mt int, @pidx int, @stime int, @rc int
EXEC master..nq_time @mt output
EXEC master..nqp_sp_try 'UpholdMonitoringPolicy', @pidx output, @stime output

/*
UpholdMonitoringPolicy
0) check for any defaunct MPs and handle them
1) handle new MPs 					
2) check for changes in the ViewHierarchy groups	
	a) apply the changes				
3) check for changes in the Machines themselves		
	a) apply the changes				
3) check for newly discovered objects			
	a) apply the changes				
	b) SET THE FLAG BACK STRAIGHT  STATUS = STATUS & 0xEFFFFFFFF
*/

-- BEGIN TRANSACTION UpholdMonitoringPolicy
-- SAVE TRANSACTION UpholdMonitoringPolicy
/* handle the bit setting for the MonitoringPolicy Objects */


/* seems like the procedure does not like Raiseerrors within a cursor
   will suppress all raise error statements that's within a cursor 
   that will be retried
*/
if not exists (select * from sysobjects where id = object_id('dbo.tmp_MonitoringPolicy'))
BEGIN
	CREATE TABLE dbo.tmp_MonitoringPolicy	(
 	objid int NOT NULL, 
 	viewid int NOT NULL,
 	retry int DEFAULT (0)
	)
END
IF (@@ERROR<>0)
BEGIN
	RAISERROR('UpholdMonitoringPolicy: Failed to create dbo.tmp_MonitoringPolicy table', 10,-1)
END

if not exists (select * from sysobjects where id = object_id('tmp_MonitoringPolicyLastRun'))
Begin
	CREATE TABLE tmp_MonitoringPolicyLastRun(
	LastRun datetime DEFAULT (getdate())
	)
End
IF (@@ERROR<>0)
BEGIN
	RAISERROR('UpholdMonitoringPolicy: Failed to create dbo.tmp_MonitoringPolicyLastRun table', 10,-1)
END

DELETE FROM dbo.tmp_MonitoringPolicy WHERE retry > 5
IF (@@ERROR<>0)
BEGIN
	RAISERROR('UpholdMonitoringPolicy: Failed to delete viewid,objid combination for which monitoring policy jobs are not getting created from dbo.tmp_MonitoringPolicy table', 10,-1)
END	

IF EXISTS(SELECT TOP 1 1 FROM dbo.tmp_MonitoringPolicy)
BEGIN
	--Previous monitoring policy evaluation is still left.
	RETURN 0
END

--Updating which objects have monitoring policy.

CREATE TABLE #MPObject(ObjID int)
IF(@@ERROR <> 0)
BEGIN
RAISERROR('UpholdMonitoringPolicy: Failed to create #MPObject', 10,-1)
END

INSERT INTO #MPObject SELECT A.ObjID 
FROM dbo.Object A, dbo.MonitoringPolicy B
	WHERE A.ObjID = B.ObjID
	AND Status & 0x40000000 = 0
IF(@@ERROR <> 0)
BEGIN
RAISERROR('UpholdMonitoringPolicy: Failed to insert data in #MPObject', 10,-1)
END

UPDATE dbo.Object SET Status = Status | 0x40000000 WHERE ObjID IN (SELECT ObjID FROM #MPObject)
/*

UPDATE dbo.Object
	SET Status = Status | 0x40000000
	FROM dbo.Object A, dbo.MonitoringPolicy B
	WHERE A.ObjID = B.ObjID
	AND Status & 0x40000000 = 0
*/
IF (@@ERROR<>0)
BEGIN
	-- ROLLBACK TRANSACTION UpholdMonitoringPolicy
	-- COMMIT TRANSACTION UpholdMonitoringPolicy
	-- exec master..nqp_sp_error @pidx
	RAISERROR('UpholdMonitoringPolicy: Failed to update Object Status 0x40000000', 10,-1)
	-- RETURN -1
END

--Setting all objects to not monitoring policy status if they are not in dbo.MonitoringPolicy
UPDATE dbo.Object SET Status = Status & 0xBFFFFFFF WHERE ObjID NOT IN (SELECT ObjID FROM #MPObject)
/*UPDATE dbo.Object

	SET Status = Status & 0xBFFFFFFF
	FROM dbo.Object 
	WHERE ObjID NOT IN (SELECT ObjID FROM dbo.MonitoringPolicy)
	AND Status & 0x40000000 = 0x40000000 
*/ 
IF (@@ERROR<>0)
BEGIN
	-- ROLLBACK TRANSACTION UpholdMonitoringPolicy
	-- COMMIT TRANSACTION UpholdMonitoringPolicy
	-- exec master..nqp_sp_error @pidx
	RAISERROR('UpholdMonitoringPolicy: Failed to update Object Status 0xBFFFFFFF', 10,-1)
	-- RETURN -1
END
/* end handling the Object status bit or Monitoring Groups */

/* Handle the case if there is not MP at all */
IF NOT EXISTS (SELECT * FROM dbo.MonitoringPolicy)
BEGIN
	UPDATE dbo.Job 
		SET Status = Status ^ 0x40000000,
		VirtualJobID = 0
		WHERE Status & 0x40000000 = 0x40000000
	IF (@@ERROR<>0)
	BEGIN
		-- ROLLBACK TRANSACTION UpholdMonitoringPolicy
		-- COMMIT TRANSACTION UpholdMonitoringPolicy
		exec master..nqp_sp_error @pidx
		RAISERROR('UpholdMonitoringPolicy: Failed to update Job Status 0x40000000', 10,-1)
		RETURN -1
	END
	-- COMMIT TRANSACTION UpholdMonitoringPolicy
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
END

/* -1) if the current process is undergoing discovery, then exit*/
IF EXISTS (SELECT * FROM dbo.ndNewObj (NOLOCK))
BEGIN
	-- COMMIT TRANSACTION UpholdMonitoringPolicy
	exec master..nqp_sp_done @pidx, @stime
	RAISERROR('UpholdMonitoringPolicy: currently undergoing discovery, will try later (1)', 10,-1)
	RETURN 0
END

/* 0) check for any defaunct MPs and handle them*/

BEGIN TRANSACTION UpholdMonitoringPolicy
SAVE TRANSACTION UpholdMonitoringPolicy
CREATE TABLE #delMPs (
	MPID int
	)
INSERT #delMPs (MPID)
	SELECT MonitoringPolicyID 
	FROM dbo.MonitoringPolicy  (NOLOCK)
	WHERE ObjID NOT IN (SELECT ObjID FROM dbo.Object (NOLOCK) WHERE Status & 0x08000000 = 0)
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION UpholdMonitoringPolicy
	COMMIT TRANSACTION UpholdMonitoringPolicy
	exec master..nqp_sp_error @pidx
	RAISERROR('UpholdMonitoringPolicy: Failed to insert into #delMPs', 10,-1)
	RETURN -1
END

INSERT #delMPs (MPID)
	SELECT MonitoringPolicyID 
	FROM dbo.MonitoringPolicy  
	WHERE VirtualKSID NOT IN (SELECT VirtualKSID FROM dbo.VirtualKS (NOLOCK))
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION UpholdMonitoringPolicy
	COMMIT TRANSACTION UpholdMonitoringPolicy
	exec master..nqp_sp_error @pidx
	RAISERROR('UpholdMonitoringPolicy: Failed to insert into #delMPs(2)', 10,-1)
	RETURN -1
END

IF EXISTS (SELECT * FROM #delMPs)
BEGIN
	CREATE TABLE #delVJs (
		VJID int
		)

	INSERT #delVJs (VJID)
		SELECT DISTINCT A.VirtualJobID
		FROM dbo.VirtualJob A, #delMPs B
		WHERE A.MonitoringPolicyID = B.MPID
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION UpholdMonitoringPolicy
		COMMIT TRANSACTION UpholdMonitoringPolicy
		exec master..nqp_sp_error @pidx
		RAISERROR('UpholdMonitoringPolicy: Failed to insert into #delVJs', 10,-1)
		RETURN -1
	END
-- this means that there is some MPs out there which should not be there	
CREATE TABLE #MPJob(JobID int,ParentJobID int,ChildCount int, Status int)
	INSERT INTO #MPJob SELECT A.JobID,ParentJobID,ChildCount,Status FROM dbo.Job A , #delVJs B
		WHERE A.Status & 0x40000000 = 0x40000000
		AND A.VirtualJobID = B.VJID
	UPDATE dbo.Job
		SET Status = CASE 
		WHEN ((ParentJobID IS NULL) AND ChildCount = 0) THEN ((Status & 0xBFFFFFFF)|0x08000000)
		ELSE (Status & 0xBFFFFFFF) 
		END,
		VirtualJobID = 0
		FROM dbo.#MPJob A , #delVJs B
		WHERE A.Status & 0x40000000 = 0x40000000
		AND A.VirtualJobID = B.VJID
	/*	
	UPDATE dbo.Job
		SET Status = CASE 
		WHEN ((ParentJobID IS NULL) AND ChildCount = 0) THEN ((Status & 0xBFFFFFFF)|0x08000000)
		ELSE (Status & 0xBFFFFFFF) 
		END,
		VirtualJobID = 0
		FROM dbo.Job A , #delVJs B
		WHERE A.Status & 0x40000000 = 0x40000000
		AND A.VirtualJobID = B.VJID
	*/
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION UpholdMonitoringPolicy
		COMMIT TRANSACTION UpholdMonitoringPolicy
		exec master..nqp_sp_error @pidx
		RAISERROR('UpholdMonitoringPolicy: Failed to Update Job', 10,-1)
		RETURN -1
	END

	DELETE dbo.VirtualJob
		WHERE VirtualJobID IN (SELECT VJID FROM #delVJs)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION UpholdMonitoringPolicy
		COMMIT TRANSACTION UpholdMonitoringPolicy
		exec master..nqp_sp_error @pidx
		RAISERROR('UpholdMonitoringPolicy: Failed to delete from VirtualJob', 10,-1)
		RETURN -1
	END

	DELETE dbo.MonitoringPolicy
		WHERE MonitoringPolicyID IN (SELECT MPID FROM #delMPs)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION UpholdMonitoringPolicy
		COMMIT TRANSACTION UpholdMonitoringPolicy
		exec master..nqp_sp_error @pidx
		RAISERROR('UpholdMonitoringPolicy: Failed to delete from MonitoringPolicy', 10,-1)
		RETURN -1
	END
END
COMMIT TRANSACTION UpholdMonitoringPolicy

--CREATE TABLE #upholdForOneMachineList (
--	ViewID int,
--	ObjID int
--	)

-- get the latest ModTime numbers for future reference
DECLARE @maxVHModTime int

SELECT @maxVHModTime = MAX(VHModificationTime)
	FROM dbo.MonitoringPolicy(NOLOCK)
IF @maxVHModTime = 0
	SET @maxVHModTime = @mt

/* 1) handle new MPs */
NewMonitoringPolicy:
-- First check if there is a new MP in place.
IF EXISTS (SELECT * FROM dbo.MonitoringPolicy (NOLOCK) WHERE VHModificationTime < 2)
BEGIN
	EXEC @rc = dbo.UpholdMPForNewMP 1
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		-- ROLLBACK TRANSACTION UpholdMonitoringPolicy
		-- COMMIT TRANSACTION UpholdMonitoringPolicy
		exec master..nqp_sp_error @pidx
		RAISERROR('UpholdMonitoringPolicy: Failed to execute UpholdMPForNewMP', 10,-1)
		RETURN -1
	END
END
-- next will handle when a group is moved under a different group
-- first see if there are any groups updated since check
-- if so, please modify

-- BEGIN TRANSACTION UpholdMonitoringPolicy
-- SAVE TRANSACTION UpholdMonitoringPolicy

GroupHierarchy:
CREATE TABLE #groupObj (
	ObjID int,
	ViewID int NULL,
	ModificationTime int NULL
	)
INSERT #groupObj (ObjID)
	SELECT DISTINCT ObjID 
	FROM dbo.Object A(NOLOCK), dbo.ObjectType B(NOLOCK)
	WHERE A.TypeID = B.TypeID
	AND B.Name IN ('NT_GenericFolder', 'UX_GenericFolder')
	AND A.Status & 0x08000000 = 0 
IF (@@ERROR<>0)
BEGIN
	-- ROLLBACK TRANSACTION UpholdMonitoringPolicy
	-- COMMIT TRANSACTION UpholdMonitoringPolicy
	exec master..nqp_sp_error @pidx
	RAISERROR('UpholdMonitoringPolicy: Failed to insert into #groupObj', 10,-1)
	RETURN -1
END
UPDATE #groupObj
	SET ViewID = B.ViewID,
	ModificationTime=B.ModificationTime
	FROM #groupObj A, dbo.ViewHierarchy B(NOLOCK)
	WHERE A.ObjID = B.ObjID
IF (@@ERROR<>0)
BEGIN
	-- ROLLBACK TRANSACTION UpholdMonitoringPolicy
	-- COMMIT TRANSACTION UpholdMonitoringPolicy
	exec master..nqp_sp_error @pidx
	RAISERROR('UpholdMonitoringPolicy: Failed to update #groupObj (1)', 10,-1)
	RETURN -1
END

--print 'this is result for #groupObj before Delete' select * from #groupObj

DELETE #groupObj
	WHERE ModificationTime < @maxVHModTime
	OR ModificationTime IS NULL
IF (@@ERROR<>0)
BEGIN
	-- ROLLBACK TRANSACTION UpholdMonitoringPolicy
	-- COMMIT TRANSACTION UpholdMonitoringPolicy
	exec master..nqp_sp_error @pidx
	RAISERROR('UpholdMonitoringPolicy: Failed to delete from #groupObj', 10,-1)
	RETURN -1
END
--print 'this is result for #groupObj AFTER Delete' select * from #groupObj

-- there is a change in groups, so, populate a 
CREATE TABLE #totalMachines(
	ViewID int,
	ObjID int,
	RootServerObjID int NULL,
	RootMachineObjID int NULL
	)

IF NOT EXISTS (SELECT * FROM #groupObj)
BEGIN
	GOTO MachineHierarchy
END
CREATE TABLE #machines (
	ViewID int,
	ObjID int,
	RootServerObjID int NULL,
	RootMachineObjID int NULL
	)
DECLARE @objid int, @viewid int
-- this cursor will get a list of all machines which are affected by this group change
DECLARE machinegroup_cursor CURSOR FOR
	SELECT ObjID, ViewID FROM #groupObj
OPEN machinegroup_cursor
IF (@@ERROR<>0)
BEGIN
	DEALLOCATE machinegroup_cursor
	-- ROLLBACK TRANSACTION UpholdMonitoringPolicy
	-- COMMIT TRANSACTION UpholdMonitoringPolicy
	exec master..nqp_sp_error @pidx
	RAISERROR('UpholdMonitoringPolicy: Failed to OPEN machinegroup_cursor', 10,-1)
	RETURN -1
END
FETCH NEXT FROM machinegroup_cursor INTO @objid, @viewid
WHILE (@@FETCH_STATUS = 0)
BEGIN
	TRUNCATE TABLE #machines

	EXEC @rc = dbo.UpholdMPGetAllMachines @viewid, @objid
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		DEALLOCATE machinegroup_cursor
		-- ROLLBACK TRANSACTION UpholdMonitoringPolicy
		-- COMMIT TRANSACTION UpholdMonitoringPolicy
		exec master..nqp_sp_error @pidx
		RAISERROR('UpholdMonitoringPolicy: Failed to exec UpholdMPGetAllMachines For ViewID=%d,ObjID=%d', 10,-1, @viewid, @objid)
		RETURN -1
	END
	INSERT #totalMachines (ViewID, ObjID, RootServerObjID, RootMachineObjID)
		SELECT ViewID, ObjID, RootServerObjID, RootMachineObjID
		FROM #machines
	IF (@@ERROR<>0)
	BEGIN
		DEALLOCATE machinegroup_cursor
		-- ROLLBACK TRANSACTION UpholdMonitoringPolicy
		-- COMMIT TRANSACTION UpholdMonitoringPolicy
		exec master..nqp_sp_error @pidx
		RAISERROR('UpholdMonitoringPolicy: Failed to exec UpholdMPGetAllMachines For ViewID=%d,ObjID=%d', 10,-1, @viewid, @objid)
		RETURN -1
	END
	FETCH NEXT FROM machinegroup_cursor INTO @objid, @viewid
END
DEALLOCATE machinegroup_cursor

--print 'this is result for #totalMachines' select * from #totalMachines


--now should add to this a list of machines that are new to the crowd.
-- from ndFillObjTable
-- from UpdateViewHiearchy (Object)
-- from 

MachineHierarchy:
-- add any machines that has changed "positions" (or added) since last time checked
INSERT #totalMachines (ViewID, ObjID, RootServerObjID, RootMachineObjID)
	SELECT ViewID, SrvObjID, SrvObjID, MachObjID
	FROM dbo.ViewServerObject(NOLOCK)
	WHERE ModificationTime > @maxVHModTime
IF (@@ERROR<>0)
BEGIN
	-- ROLLBACK TRANSACTION UpholdMonitoringPolicy
	-- COMMIT TRANSACTION UpholdMonitoringPolicy
	exec master..nqp_sp_error @pidx
	RAISERROR('UpholdMonitoringPolicy: Failed to INSERT #totalMachines (ViewID, ...', 10,-1)
	RETURN -1
END
-- this cursor will use the machine affected list and uphold the MP for a single job

--print '#totalMachines' select * from #totalMachines

DECLARE singlemachine_cursor CURSOR FOR
	SELECT DISTINCT ViewID, ObjID FROM #totalMachines WHERE RootMachineObjID IS NOT NULL
OPEN singlemachine_cursor
IF (@@ERROR<>0)
BEGIN
	DEALLOCATE singlemachine_cursor
	-- ROLLBACK TRANSACTION UpholdMonitoringPolicy
	-- COMMIT TRANSACTION UpholdMonitoringPolicy
	exec master..nqp_sp_error @pidx
	RAISERROR('UpholdMonitoringPolicy: Failed to OPEN singlemachine_cursor', 10,-1)
	RETURN -1
END
FETCH NEXT FROM singlemachine_cursor INTO @viewid, @objid
WHILE (@@FETCH_STATUS = 0)
BEGIN

--print ' this is before exec UpholdMPForOneMachine'  select @viewid ViewID, @objid ObjID  select * from #totalMachines where ObjID = @objid and ViewID = @viewid

--EXEC @rc = dbo.UpholdMPForOneMachine @viewid, @objid 
	INSERT INTO dbo.tmp_MonitoringPolicy (objid,viewid) SELECT @objid,@viewid WHERE NOT EXISTS (SELECT 1 FROM dbo.tmp_MonitoringPolicy WHERE objid = @objid and viewid = @viewid)
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('UpholdMonitoringPolicy: Failed to insert in table dbo.tmp_NewMonitoringPolicy ViewID=%d,ObjID=%d for evaluation', 10,-1, @viewid, @objid)
	END

/*
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		RAISERROR('UpholdMonitoringPolicy: Failed to exec UpholdMPForOneMachine For ViewID=%d,ObjID=%d', 10,-1, @viewid, @objid)
	END
*/
	FETCH NEXT FROM singlemachine_cursor INTO @viewid, @objid
END
DEALLOCATE singlemachine_cursor

--print 'after UpholdForOneMachine' select DISTINCT RootSrvObjID, JobCount from Object where JobCount >0

-- here looking for newly discovered objects
--print 'here looking for newly discovered objects'

CREATE TABLE #newmach (MachineObjID int NULL)
CREATE TABLE #newobject (ObjID int NOT NULL, MachineObjID int NULL, ServerObjID int NULL, TypeID int NULL)
CREATE TABLE #newviewobject (ViewID int, ObjID int NOT NULL, MachineObjID int NULL, ServerObjID int NULL, TypeID int NULL)

INSERT #newmach (MachineObjID)
	SELECT DISTINCT RootMachineObjID 
	FROM dbo.Object(NOLOCK) 
	WHERE Status & 0x18000000 = 0x10000000 
IF (@@ROWCOUNT = 0 OR @@ERROR <> 0)
BEGIN
	GOTO Leave
END
--print 'before delete from #newmach' select * from #newmach

DELETE #newmach WHERE MachineObjID IS NULL

--print 'after delete from #newmach' select * from #newmach

INSERT #newobject (ObjID, MachineObjID, ServerObjID, TypeID)
	SELECT A.ObjID, A.RootMachineObjID, A.RootSrvObjID, A.TypeID
	FROM dbo.Object A(NOLOCK), #newmach B
	WHERE A.RootMachineObjID = B.MachineObjID
	AND A.Status & 0x08000000 = 0
IF (@@ROWCOUNT = 0 OR @@ERROR <> 0)
BEGIN
	GOTO Leave
END

INSERT #newviewobject (ViewID, ObjID, MachineObjID, ServerObjID, TypeID)
	SELECT DISTINCT B.ViewID, A.ObjID, A.MachineObjID, A.ServerObjID, A.TypeID
	FROM #newobject A, dbo.ViewHierarchy B (NOLOCK)
	WHERE A.ObjID = B.ObjID
	AND B.Status & 0x08000000 = 0
	AND B.ModificationTime > @maxVHModTime
IF (@@ROWCOUNT = 0 OR @@ERROR <> 0)
BEGIN
	GOTO Leave
END

--print 'after #newviewobject' select * from #newviewobject

CREATE TABLE #currentMPJobs (
	MonitoringPolicyID int,
	VirtualJobID int,
	GroupObjID int NOT NULL,
	ViewID int,
	JobID int,
	MachineObjID int,
	JobName varchar(255) 
	)

INSERT #currentMPJobs (MonitoringPolicyID, VirtualJobID, GroupObjID, ViewID, JobID, MachineObjID, JobName)
	SELECT A.MonitoringPolicyID, B.VirtualJobID, A.ObjID, A.ViewID, C.JobID, C.MachineObjID, C.KSName
	FROM dbo.MonitoringPolicy A (NOLOCK), dbo.VirtualJob B (NOLOCK), dbo.Job C(NOLOCK), #newmach D
	WHERE A.MonitoringPolicyID = B.MonitoringPolicyID
	AND B.VirtualJobID = C.VirtualJobID
	AND C.MachineObjID = D.MachineObjID
	AND C.ParentJobID IS NOT NULL
	AND C.Status & 0x08000000 = 0
IF (@@ROWCOUNT = 0 OR @@ERROR <> 0)
BEGIN
	GOTO Leave
END

CREATE TABLE #newobj_2 (
	MonitoringPolicyID int NOT NULL,
	VirtualJobID int NOT NULL,
	GroupObjID int NOT NULL,
	JobID int NOT NULL,
	MachineObjID int NOT NULL,
	ObjID int NOT NULL,
	ServerObjID int NOT NULL,
	TypeID int NOT NULL,
	JobName varchar(255) 
)
INSERT #newobj_2 (MonitoringPolicyID, VirtualJobID, GroupObjID, JobID, MachineObjID, ObjID, ServerObjID, TypeID, JobName)
	SELECT DISTINCT A.MonitoringPolicyID, A.VirtualJobID, A.GroupObjID, A.JobID, A.MachineObjID, B.ObjID, B.ServerObjID, B.TypeID , JobName
	FROM #currentMPJobs A, #newviewobject B
	WHERE A.ViewID = B.ViewID
	AND A.MachineObjID = B.MachineObjID
	AND A.JobID IS NOT NULL
	AND A.MachineObjID IS NOT NULL
	AND B.ObjID IS NOT NULL
	AND B.ServerObjID IS NOT NULL
	AND B.TypeID IS NOT NULL

-- if it is already in there, then don't bother

DELETE A
 FROM #newobj_2 A, dbo.JobObject B
  WHERE A.JobID = B.JobID
  AND A.ObjID = B.TargetObjID
  AND B.Status & 0x08000000 = 0

-- if KS is not applicable anyway, then don't bother

DELETE A
 FROM #newobj_2 A LEFT JOIN 
	(SELECT Name JobName, TypeID TypeID
	  FROM dbo.VirtualKS A JOIN dbo.VirtualKS_ObjectType B
	   ON A.VirtualKSID = B.VirtualKSID
	) B
  ON A.JobName = B.JobName
  AND A.TypeID = B.TypeID
   WHERE B.TypeID IS NULL

/* 
Here, we need to do a match to identify if a root server needs to have this job
We only care about this for views in which the rootserver<>rootmachine 
In other cases, we don't care as NT will always hide
*/

DECLARE @w_jobid int, @w_machineobjid int, @w_objid int, @w_serverobjid int, @w_typeid int
DECLARE newobj_cursor CURSOR FOR
	SELECT JobID, MachineObjID, ObjID, ServerObjID, TypeID FROM #newobj_2
OPEN newobj_cursor
IF (@@ERROR<>0)
BEGIN
	DEALLOCATE newobj_cursor
	-- ROLLBACK TRANSACTION UpholdMonitoringPolicy
	-- COMMIT TRANSACTION UpholdMonitoringPolicy
	exec master..nqp_sp_error @pidx
	RAISERROR('UpholdMonitoringPolicy: Failed to OPEN newobj_cursor', 10,-1)
	RETURN -1
END
FETCH NEXT FROM newobj_cursor INTO @w_jobid, @w_machineobjid, @w_objid, @w_serverobjid, @w_typeid
WHILE (@@FETCH_STATUS = 0)
BEGIN

--print 'going into dbo.UpholdMPSubModifyChildJob with ' select @w_jobid JobID, @w_machineobjid MachineObjID, @w_objid ObjID, @w_serverobjid ServerObjID, @w_typeid TypeID

	EXEC @rc = dbo.UpholdMPSubModifyChildJob @w_jobid, @w_machineobjid, @w_objid, @w_serverobjid, @w_typeid
/*
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		RAISERROR('UpholdMonitoringPolicy: Failed to exec dbo.UpholdMPSubModifyChildJob For JobID= %d and ObjID = %d', 10,-1, @w_jobid, @w_objid)
	END
*/
	FETCH NEXT FROM newobj_cursor INTO @w_jobid, @w_machineobjid, @w_objid, @w_serverobjid, @w_typeid
END
DEALLOCATE newobj_cursor

--print 'after UpholdMPSubModifyChildJob' select DISTINCT RootSrvObjID, JobCount from Object where JobCount >0


--NOW MUST handle the rediscovered machines
--MUST UPDATE ALL the VHModificationTime or this thing will keep draggin on

-- At the end, must set the Status of the Object to Status = Status & 0xEFFFFFFF
-- to get rid of the dummy status.
Leave:
UPDATE dbo.Object
	SET Status = Status & 0xEFFFFFFF
	WHERE Status & 0x10000000 = 0x10000000 
IF (@@ERROR<>0)
BEGIN
	-- ROLLBACK TRANSACTION UpholdMonitoringPolicy
	-- COMMIT TRANSACTION UpholdMonitoringPolicy
	exec master..nqp_sp_error @pidx
	RAISERROR('UpholdMonitoringPolicy: Failed to update Object Status 0xEFFFFFFF', 10,-1)
	RETURN -1
END
UPDATE dbo.MonitoringPolicy
	SET VHModificationTime = @mt - 2
IF (@@ERROR<>0)
BEGIN
	-- ROLLBACK TRANSACTION UpholdMonitoringPolicy
	-- COMMIT TRANSACTION UpholdMonitoringPolicy
	exec master..nqp_sp_error @pidx
	RAISERROR('UpholdMonitoringPolicy: Failed to update MonitoringPolicy', 10,-1)
	RETURN -1
END
-- COMMIT TRANSACTION UpholdMonitoringPolicy
-- update all the monitoring policy job from ready to run_pending.

UPDATE dbo.Job Set Status = (Status | 0x02)
               WHERE (Status & 0x480000FF  =  0x40000000)
IF (@@ERROR<>0)
BEGIN
    exec master..nqp_sp_error @pidx
    RAISERROR('UpholdMonitoringPolicy: Failed to update job status', 10,-1)
    RETURN -1
END

--ENG91664 rollback on 10/2/02 fix from MS side
/*DECLARE @jobid int
DECLARE @propid int
DECLARE @ScheduleXMLPt int
DECLARE @xml varchar(7900)
CREATE TABLE #tmpStopJob 
(JobID int NOT NULL, 
 ScheduleXML varchar(7900) NULL)
INSERT #tmpStopJob (JobID, ScheduleXML)
SELECT JobID , TextField 
FROM dbo.Job A, dbo.Props B (NOLOCK), dbo.TextPt C(NOLOCK)  -- for locking purposes
    WHERE A.Status & 0x480000FF = 0x40000004
    AND A.ParentJobID IS NOT NULL -- only for children
    AND A.PropID = B.PropID
    AND B.ScheduleXMLPt = C.TextPointerID
IF (@@ROWCOUNT > 0)
BEGIN
            Declare m_cursor Cursor For
            Select JobID, ScheduleXML From #tmpStopJob
            Open m_cursor
            Fetch Next From m_cursor INTO @jobid, @xml 
            While (@@Fetch_Status = 0)
            BEGIN
                IF CHARINDEX ('Default type="runonce"', @xml) = 0
                BEGIN
                        Update dbo.Job Set Status = (Status ^ 0x04) | 0x02 Where JobID = @jobid
                        IF (@@ERROR<>0)
                        BEGIN
		    	    exec master..nqp_sp_error @pidx
                            RAISERROR('UpholdMonitoringPolicy: Failed to update job status for JobID = %d', 10,-1, @jobid)
			    RETURN -1
                        END
                END
                Fetch Next From m_cursor INTO @jobid, @xml
            END
            Deallocate m_cursor
END*/

--Added in TT 207054 for deleting MP Policy which are deleted from CC
EXEC @rc = dbo.DataSourceRemoval_CCMP_Cleanup
IF(@rc <> 0 OR @@ERROR <> 0)
BEGIN
	RAISERROR('UpholdMonitoringPolicy: Failed to cleanup MP Policy which are deleted from CC', 10,-1)
	RETURN -1	
END
-- End of addition

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


