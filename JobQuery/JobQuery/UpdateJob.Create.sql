USE [QDB]
GO

/****** Object:  StoredProcedure [dbo].[UpdateJobInfo]    Script Date: 2018/3/23 ¤U¤È 03:12:18 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER OFF
GO

CREATE PROCEDURE  [dbo].[UpdateJobInfo]
 @jobid int,  -- can be both parent and child; if child, then only update one; if parent, update all children as well
 @versid int,
 @param text,
 @sched text,
 @ds text,
 @advance text,
 @actiondef text,
 @discovery text = null
AS
/* Starting: ENG207796 TextPt Cleanup code */
DECLARE @parent_job_id int
CREATE TABLE #PropIDs (PropID int)
IF (@@ERROR <> 0)
BEGIN
 RAISERROR('UpdateJobInfo: Failed on creation of #PropIDs temp table', 18, -1)
 RETURN -1
END
CREATE TABLE #TextPtIDs (TextPointerID int)
IF (@@ERROR <> 0)
BEGIN
 RAISERROR('UpdateJobInfo: Failed on creation of #TextPtIDs temp table', 18, -1)
 RETURN -1
END
CREATE TABLE #PropIDsFinal (PropID int)
IF (@@ERROR <> 0)
BEGIN
 RAISERROR('UpdateJobInfo: Failed on creation of #PropIDsFinal temp table', 18, -1)
 RETURN -1
END
CREATE TABLE #TextPtIDsFinal (TextPointerID int)
IF (@@ERROR <> 0)
BEGIN
 RAISERROR('UpdateJobInfo: Failed on creation of #TextPtIDsFinal temp table', 18, -1)
 RETURN -1
END
SELECT @parent_job_id = ParentJobID FROM dbo.Job WHERE JobID = @jobid
IF (@@ERROR <> 0)
BEGIN
 RAISERROR('UpdateJobInfo: Error while retrieveing ParentJobID from dbo.Job for JobID = %d', 18, -1, @jobid)
 RETURN -1
END
IF(@parent_job_id IS NULL) --we are changing properties of parent job id
BEGIN
  INSERT INTO #PropIDs SELECT PropID FROM dbo.Job WHERE ParentJobID = @jobid
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting PropID in #PropIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #PropIDs SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @jobid
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting PropID in #PropIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT DataSourceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @jobid)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting DataSourceXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT DataSourceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @jobid)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting DataSourceXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT ParameterXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @jobid) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting ParameterXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT ParameterXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @jobid) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting ParameterXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT ScheduleXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @jobid)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting ScheduleXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT ScheduleXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @jobid)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting ScheduleXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT AdvanceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @jobid) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting AdvanceXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT AdvanceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @jobid) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting AdvanceXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT ActionDefXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @jobid)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting ActionDefXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT ActionDefXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @jobid)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting ActionDefXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT PrivateObjListXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @jobid) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting PrivateObjListXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT PrivateObjListXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @jobid) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting PrivateObjListXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END
	INSERT INTO #TextPtIDs SELECT DiscoveryXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @jobid) 
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('UpdateJobInfo: Error while inserting DiscoveryXMLPt in #TextPtIDs', 18, -1)
		RETURN -1
	END
	INSERT INTO #TextPtIDs SELECT DiscoveryXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @jobid) 
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('UpdateJobInfo: Error while inserting DiscoveryXMLPt in #TextPtIDs', 18, -1)
		RETURN -1
	END
END
ELSE
BEGIN
  INSERT INTO #PropIDs SELECT PropID FROM dbo.Job WHERE ParentJobID = @parent_job_id
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting PropID in #PropIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #PropIDs SELECT PropID FROM dbo.ParentJobProperty WHERE  JobID = @parent_job_id
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting PropID in #PropIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT DataSourceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @parent_job_id)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting DataSourceXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT DataSourceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @parent_job_id)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting DataSourceXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT ParameterXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @parent_job_id)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting ParameterXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT ParameterXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @parent_job_id) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting ParameterXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT ScheduleXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @parent_job_id)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting ScheduleXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT ScheduleXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE JobID = @parent_job_id)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting ScheduleXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT AdvanceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @parent_job_id)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting AdvanceXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT AdvanceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @parent_job_id) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting AdvanceXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT ActionDefXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @parent_job_id)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting ActionDefXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT ActionDefXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @parent_job_id)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting ActionDefXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT PrivateObjListXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @parent_job_id)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting PrivateObjListXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDs SELECT PrivateObjListXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @parent_job_id) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting PrivateObjListXMLPt in #TextPtIDs', 18, -1)
    RETURN -1
  END
	INSERT INTO #TextPtIDs SELECT DiscoveryXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @parent_job_id) 
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('UpdateJobInfo: Error while inserting DiscoveryXMLPt in #TextPtIDs', 18, -1)
		RETURN -1
	END
	INSERT INTO #TextPtIDs SELECT DiscoveryXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @parent_job_id) 
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('UpdateJobInfo: Error while inserting DiscoveryXMLPt in #TextPtIDs', 18, -1)
		RETURN -1
	END
END
/* Ending: ENG207796 TextPt Cleanup code */
/* start new code */
/* need to check if this is part of a monitoring policy */
/* if yes then we get out */
DECLARE @w_status int,@bpoverrides int
DECLARE @c_status int
SELECT @w_status = Status FROM dbo.Job WHERE JobID = @jobid
IF (@@ERROR <> 0)
BEGIN
 RAISERROR('UpdateJobInfo: Error while retrieveing Status from dbo.Job for JobID = %d', 18, -1, @jobid)
 RETURN -1
END
IF (@w_status & 0x40000000 = 0x40000000) 
BEGIN -- this means that the job is a monitoring policy job and should not be fiddled with
 RAISERROR('UpdateJobInfo: JobID = %d is a job started by a MonitoringPolicy.  Delete the MemberKS or remove the MonitoringPolicy!', 18, -1, @jobid)
 RETURN -1
END
/* end new code */
DECLARE @parentjobid int, @rc int, @status int, @mt int
DECLARE @machineobjid int
DECLARE @parentvers_propid int, @propid int
DECLARE @stime int, @pidx int,@entitytype int
DECLARE @ksname varchar (256), @sourceid int, @buildid varchar(20)
SELECT @ksname=KSName, @parentjobid=ParentJobID, @status=Status, @machineobjid=MachineObjID, 
 @sourceid=SourceID, @buildid=BuildID, @propid=PropID FROM dbo.Job 
 WHERE JobID=@jobid AND Status&0x08000000=0
IF (@@ROWCOUNT<>1 OR @@ERROR <> 0)
BEGIN
 RAISERROR('UpdateJobInfo: invalid jobid %d', 18, -1, @jobid)
 RETURN -1
END
/* non-admin user can't restart an admin-only job */
EXEC @rc = dbo.ifadmin
IF (@@ERROR<>0 OR (@rc=0 AND @status&0x02000000<>0))
BEGIN
 RAISERROR('UpdateJobInfo: non-admin user cannot restart admin-only job %d nor modify its properties',18,-1,@jobid)
 RETURN -1
END
DECLARE @nq_debug int
EXEC @rc = dbo.GetGlobalPref 9999 /* GPREF_NQ_DEBUG */, @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
 RAISERROR('failed dbo.GetGlobalPref 9999.', 18, -1)
 RETURN -1
END
EXEC nq_time @mt output
BEGIN
  exec @rc = dbo.nqListUserRole
  IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
  BEGIN
 RAISERROR('UpdateJobInfo: nqListUserRole err. jobid %d', 18, -1, @jobid)
 RETURN -1023
  END
END
/* Check Machine Exception security */
IF EXISTS(SELECT * FROM dbo.SExRight S, dbo.SUserRole R WHERE S.RoleID = R.RoleID AND MachineObjID = @machineobjid AND RightID = 1001 AND UserName=USER_NAME())/*SECRIGHT_JOBSEXISTING_STARTSTOPCLOSE*/
BEGIN
  RAISERROR('UpdateJobInfo: User does not have the right to start and stop jobs on the machine with machineobjid %d', 18, -1, @machineobjid)
  RETURN -1023
END
IF (@@ERROR <> 0)
BEGIN
  RAISERROR('UpdateJobInfo: failed in IF EXISTS(SELECT * FROM dbo.SExRight S, dbo.SUserRole R WHERE...', 18, -1)
  RETURN -1
END
/* Check Role Right security */
/* 
   first need to check if there is any record at all (i.e. Security Manager has been opened) 
   and the entry for the user executing the proc is available in the SUser table. 
   i.e he has been assigned any specific permission in security manager
*/
IF EXISTS (SELECT 1 FROM dbo.SUserRole UR INNER JOIN SUser U ON U.UserName = UR.UserName WHERE U.UserName = USER_NAME())
BEGIN
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('UpdateJobInfo: failed in IF EXISTS (SELECT * FROM dbo.SUserRole)', 18, -1)
		RETURN -1
	END
 IF NOT EXISTS(SELECT * FROM dbo.SUserRole S, dbo.SRoleRight R WHERE S.RoleID = R.RoleID AND R.RightID = 1002 AND R.Value = 1 AND UserName=USER_NAME())/*SECRIGHT_JOBSEXISTING_STARTSTOPCLOSE*/
 BEGIN
   RAISERROR('UpdateJobInfo: User does not have the right to start, stop, close and modify job properties', 18, -1)
   RETURN -1023
 END
END
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('UpdateJobInfo: failed in IF EXISTS (SELECT * FROM dbo.SUserRole)', 18, -1)
	RETURN -1
END
SELECT @entitytype = dbo.MPex_fnGetEntityType(N'Job')
BEGIN TRANSACTION UpdateJobInfo
SAVE TRANSACTION UpdateJobInfo
/* do this for both child and parent job (but parentjob does not turn on JOB_RESTART bit)*/
IF (@parentjobid IS NULL)  --this means that we're updating a parent job
BEGIN
 SELECT @parentjobid = @jobid
 SELECT @parentvers_propid = PropID FROM dbo.ParentJobProperty WHERE JobID = @parentjobid AND VersID = @versid
IF (@@ERROR <> 0)
BEGIN
  ROLLBACK TRANSACTION UpdateJobInfo
  COMMIT TRANSACTION UpdateJobInfo
  RAISERROR('UpdateJobInfo: error from SELECT @parentvers_propid = PropID FROM dbo.ParentJobProperty WHERE ....', 18, -1)
  RETURN -1
END
 INSERT  dbo.Props (DataSourceXMLPt, ParameterXMLPt, ScheduleXMLPt, AdvanceXMLPt, ActionDefXMLPt, PrivateObjListXMLPt, ReservedInteger1, ReservedInteger2, ReservedVarchar,DiscoveryXMLPt)
  SELECT  DataSourceXMLPt, ParameterXMLPt, ScheduleXMLPt, AdvanceXMLPt, ActionDefXMLPt, PrivateObjListXMLPt, ReservedInteger1, ReservedInteger2, ReservedVarchar,DiscoveryXMLPt
  FROM  dbo.Props WHERE PropID = @parentvers_propid
 IF (@@ERROR <> 0)
 BEGIN
  ROLLBACK TRANSACTION UpdateJobInfo
  COMMIT TRANSACTION UpdateJobInfo
  RAISERROR('UpdateJobInfo: cannot insert into Props for PropID = %d.', 18, -1, @parentvers_propid)
  RETURN -1
 END
 SELECT @parentvers_propid = @@IDENTITY
 EXEC @rc = dbo.UpdatePropText @parentvers_propid, @ds, @param, @sched, @advance, @actiondef, NULL,@discovery
 IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
 BEGIN
  ROLLBACK TRANSACTION UpdateJobInfo
  COMMIT TRANSACTION UpdateJobInfo
  RAISERROR('UpdateJobInfo: cannot update Props for PropID = %d.', 18, -1, @parentvers_propid)
  RETURN -1
 END
 UPDATE dbo.ParentJobProperty SET PropID = @parentvers_propid WHERE JobID = @jobid AND VersID = @versid
 IF (@@ERROR <> 0)
 BEGIN
  ROLLBACK TRANSACTION UpdateJobInfo
  COMMIT TRANSACTION UpdateJobInfo
  RAISERROR('UpdateJobInfo: cannot update ParentJobProperty for jobid = %d.', 18, -1, @parentjobid)
  RETURN -1
 END
 IF (EXISTS(SELECT 1 from dbo.ParameterOverrides WHERE entityid = @parentjobid AND
					entitytype = dbo.MPex_fnGetEntityType(N'Job')
					AND parentjobid IS NULL AND versid = @versid))
	SELECT @bpoverrides = 1
 ELSE
	SELECT @bpoverrides = 0
 DECLARE childjob_cursor CURSOR FOR 
  SELECT JobID, MachineObjID, Status FROM dbo.Job WHERE ParentJobID = @parentjobid AND Status&0x08000000=0 AND VersID = @versid
 OPEN childjob_cursor
 FETCH NEXT FROM childjob_cursor INTO @jobid, @machineobjid, @c_status
 WHILE (@@FETCH_STATUS=0)
 BEGIN
  IF EXISTS(SELECT * FROM dbo.SExRight S, dbo.SUserRole R WHERE S.RoleID = R.RoleID AND MachineObjID = @machineobjid AND RightID = 1002 AND UserName=USER_NAME())/*SECRIGHT_JOBSEXISTING_STARTSTOPCLOSE*/
  BEGIN
       DEALLOCATE childjob_cursor
      ROLLBACK TRANSACTION UpdateJobInfo
      COMMIT TRANSACTION UpdateJobInfo
      RAISERROR('UpdateJobInfo: User does not have the right to change the property of the jobs on the machine with machineobjid equal to %d.', 18, -1, @machineobjid)
      RETURN -1023
  END
  EXEC nq_time @mt output
  if (@w_status & 0x01000000 = 0)  -- parent has no action 
   SELECT @c_status = @c_status & 0xFEFFFFFF
		SELECT @c_status = (CASE WHEN (@c_status & 1) = 1 THEN (@c_status | 0x10000000) ELSE @c_status END)
/*  UPDATE  dbo.Job
    SET PropID = @parentvers_propid, 
   Status = Status |(CASE WHEN (@status&1=1) THEN 0x10000000 ELSE 0 END),
   ModificationTime = @mt
    WHERE JobID = @jobid -- no need to filter on Job.Status
*/
  UPDATE  dbo.Job
    SET PropID = @parentvers_propid, 
   Status = @c_status, 
   ModificationTime = @mt
    WHERE JobID = @jobid -- no need to filter on Job.Status
  IF (@@ERROR <>0)
  BEGIN
   DEALLOCATE childjob_cursor
   ROLLBACK TRANSACTION UpdateJobInfo
   COMMIT TRANSACTION UpdateJobInfo
   RAISERROR('UpdateJobInfo: cannot update Job Prop and Status for jobid = %d.', 18, -1, @jobid)
   RETURN -1
  END
  EXEC @rc = dbo.MPex_DeleteParamOverrides @jobid,@versid,@entitytype 
  IF (@rc <> 0)
  BEGIN
		DEALLOCATE childjob_cursor
		ROLLBACK TRANSACTION UpdateJobInfo
		COMMIT TRANSACTION UpdateJobInfo
		RAISERROR('UpdateJobInfo: failed to mark delete old overrides for job, jobid = %d.', 18, -1, @jobid)
		RETURN -1
  END
  IF (@bpoverrides = 1)
  BEGIN
		 INSERT INTO dbo.ParameterOverrides
        (
            entityid,
            versid,
            entitytype,
            actionkp,
            ksname,
            propname,
            proptype,
            objid,
            status,
            valuestamp,
            parentjobid,
            paramindex,
            ksgname
        )
        SELECT
            @jobid as 'entityid',
            @versid,
            p.entitytype,
            p.actionkp,
            p.ksname,
            p.propname,
            p.proptype,
            @machineobjid as 'objid',
            p.status,
            null as 'valuestamp',
            @parentjobid as 'parentjobid',
            p.paramindex,
            p.ksgname
        FROM
            dbo.ParameterOverrides p WITH (NOLOCK)
            LEFT JOIN dbo.ParameterOverrides existing WITH (NOLOCK)
                ON (@jobid = existing.[entityid] 
                    AND p.[entitytype] = existing.[entitytype]      
                    AND @versid = existing.[versid]
                    AND p.[actionkp] = existing.[actionkp]
                    AND p.[ksname] = existing.[ksname]
                    AND p.[propname] = existing.[propname]
                    AND p.[proptype] = existing.[proptype]
                    AND @machineobjid = existing.[objid]
                    AND @parentjobid = existing.[parentjobid]
                    AND p.[paramindex] = existing.[paramindex]
                    AND p.[ismsaction] = existing.[ismsaction]
                    AND existing.status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED') = 0)
        WHERE
            p.entityid = @parentjobid
            AND p.entitytype = dbo.MPex_fnGetEntityType(N'Job')
            AND p.versid = @versid
            AND (p.status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED') = 0)
            AND existing.[entityid] IS NULL
		IF (@@ERROR <> 0)
		BEGIN
			DEALLOCATE childjob_cursor
			ROLLBACK TRANSACTION UpdateJobInfo
			COMMIT TRANSACTION UpdateJobInfo
			RAISERROR('UpdateJobInfo: cannot insert overrides for job, jobid = %d.', 18, -1, @jobid)
			RETURN -1
		END			
  END
  FETCH NEXT FROM childjob_cursor INTO @jobid, @machineobjid,  @c_status
 END
 DEALLOCATE childjob_cursor
END
ELSE  -- this means that we're updating a child job
BEGIN
  IF EXISTS (SELECT * FROM dbo.SExRight S, dbo.SUserRole R WHERE S.RoleID = R.RoleID AND MachineObjID = @machineobjid AND RightID = 1002 AND UserName=USER_NAME())/*SECRIGHT_JOBSEXISTING_STARTSTOPCLOSEPROPERTIES*/
  BEGIN
   ROLLBACK TRANSACTION UpdateJobInfo
   COMMIT TRANSACTION UpdateJobInfo
   RAISERROR('UpdateJobInfo: User does not have the right to change the property of the jobs on the machine with machineobjid equal to %d.', 18, -1, @machineobjid)
   RETURN -1023
  END
  IF (@@ERROR <>0)
  BEGIN
   ROLLBACK TRANSACTION UpdateJobInfo
   COMMIT TRANSACTION UpdateJobInfo
   RAISERROR('UpdateJobInfo: failed in IF EXISTS (SELECT * FROM dbo.SExRight S, dbo.SUserRole R WHERE...', 18, -1)
   RETURN -1
  END
 INSERT  dbo.Props (DataSourceXMLPt, ParameterXMLPt, ScheduleXMLPt, AdvanceXMLPt, ActionDefXMLPt, PrivateObjListXMLPt, ReservedInteger1, ReservedInteger2, ReservedVarchar,DiscoveryXMLPt)
   SELECT  DataSourceXMLPt, ParameterXMLPt, ScheduleXMLPt, AdvanceXMLPt, ActionDefXMLPt, PrivateObjListXMLPt, ReservedInteger1, ReservedInteger2, ReservedVarchar,DiscoveryXMLPt
   FROM  dbo.Props WHERE PropID = @propid
 IF (@@ERROR <> 0)
 BEGIN
  ROLLBACK TRANSACTION UpdateJobInfo
  COMMIT TRANSACTION UpdateJobInfo
  RAISERROR('UpdateJobInfo: cannot insert into Props for PropID = %d.', 18, -1, @propid)
  RETURN -1
 END
 SELECT @propid = @@IDENTITY
 EXEC @rc = dbo.UpdatePropText @propid, @ds, @param, @sched, @advance, @actiondef, NULL,@discovery
 IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
 BEGIN
  ROLLBACK TRANSACTION UpdateJobInfo
  COMMIT TRANSACTION UpdateJobInfo
  RAISERROR('UpdateJobInfo: cannot update Props for PropID = %d.', 18, -1, @propid)
  RETURN -1
 END
 UPDATE  dbo.Job 
  SET Status = Status |(CASE WHEN (@status&1=1) THEN 0x10000000 ELSE 0 /*JOB_RESTART*/ END),
   PropID = @propid,
   ModificationTime = @mt
 WHERE  JobID = @jobid
 IF (@@ERROR <> 0)
 BEGIN
  ROLLBACK TRANSACTION UpdateJobInfo
  COMMIT TRANSACTION UpdateJobInfo
  RAISERROR('UpdateJobInfo: failed to update Job, jobid=%d.', 18, -1, @jobid)
  RETURN -1
 END
 IF (ISNULL(DATALENGTH(@ds),0) > 0) OR (@ds IS NOT NULL)
 BEGIN
  EXEC @rc = dbo.CreateJobHistory @jobid, @ksname, @status, 'Property-change: Data-Source', @versid, @buildid, @sourceid
    IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
  BEGIN
  ROLLBACK TRANSACTION UpdateJobInfo
  COMMIT TRANSACTION UpdateJobInfo
   RAISERROR('UpdateJobInfo: CreateJobHistory failed, jobid %d',18,-1,@jobid)
   RETURN -1
  END
 END
 IF (ISNULL(DATALENGTH(@param),0) > 0) OR (@param IS NOT NULL)
 BEGIN
  EXEC @rc = dbo.CreateJobHistory @jobid, @ksname, @status, 'Property-change: Parameter', @versid, @buildid, @sourceid
  IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
  BEGIN
  ROLLBACK TRANSACTION UpdateJobInfo
  COMMIT TRANSACTION UpdateJobInfo
   RAISERROR('UpdateJobInfo: CreateJobHistory failed, jobid %d',18,-1,@jobid)
   RETURN -1
  END
 END
 IF (ISNULL(DATALENGTH(@sched),0) > 0) OR (@sched IS NOT NULL)
 BEGIN
  EXEC @rc = dbo.CreateJobHistory @jobid, @ksname, @status, 'Property-change: Schedule', @versid, @buildid, @sourceid
  IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
  BEGIN
  ROLLBACK TRANSACTION UpdateJobInfo
  COMMIT TRANSACTION UpdateJobInfo
   RAISERROR('UpdateJobInfo: CreateJobHistory failed, jobid %d',18,-1,@jobid)
   RETURN -1
  END
 END
 IF (ISNULL(DATALENGTH(@advance),0) > 0) OR (@advance IS NOT NULL)
 BEGIN
  EXEC @rc = dbo.CreateJobHistory @jobid, @ksname, @status, 'Property-change: Advance-options', @versid, @buildid, @sourceid
  IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
  BEGIN
  ROLLBACK TRANSACTION UpdateJobInfo
  COMMIT TRANSACTION UpdateJobInfo
   RAISERROR('UpdateJobInfo: CreateJobHistory failed, jobid %d',18,-1,@jobid)
   RETURN -1
  END
 END
 IF (ISNULL(DATALENGTH(@actiondef),0) > 0) OR (@actiondef IS NOT NULL)
 BEGIN
  EXEC @rc = dbo.CreateJobHistory @jobid, @ksname, @status, 'Property-change: Action-Definition', @versid, @buildid, @sourceid
  IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
  BEGIN
  ROLLBACK TRANSACTION UpdateJobInfo
  COMMIT TRANSACTION UpdateJobInfo
   RAISERROR('UpdateJobInfo: CreateJobHistory failed, jobid %d',18,-1,@jobid)
   RETURN -1
  END
 END
 IF (ISNULL(DATALENGTH(@discovery),0) > 0) OR (@discovery IS NOT NULL)
 BEGIN
  EXEC @rc = dbo.CreateJobHistory @jobid, @ksname, @status, 'Property-change: discovery-options', @versid, @buildid, @sourceid
  IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
  BEGIN
  ROLLBACK TRANSACTION UpdateJobInfo
  COMMIT TRANSACTION UpdateJobInfo
   RAISERROR('UpdateJobInfo: CreateJobHistory failed, jobid %d',18,-1,@jobid)
   RETURN -1
  END
 END
	Declare @MasterJobID  int, @Masterstatus int
	Select @MasterJobID = MasterJobID, @Masterstatus = Status  From dbo.Job Where JobID =@jobid AND Status&0x08000000=0
	If (@MasterJobID is NULL AND @Masterstatus &0x00004000=0x00004000 )--Virtual machine's job
	Begin
		Declare @depJobList Table (JobID int, MachineObjID int, Status int, RowID int IDENTITY )
		Declare @ncount int, @depjobid int , @JobCount int
		Insert Into @depJobList (JobID, MachineObjID, Status) 
			Select JobID, MachineObjID, Status From dbo.Job Where MasterJobID = @jobid 
		IF (@@ERROR<>0 OR @@ROWCOUNT <1)	        
		BEGIN
		        ROLLBACK TRANSACTION UpdateJobInfo
		        COMMIT TRANSACTION UpdateJobInfo
			RAISERROR('UpdateJobInfo: (jobid %d):unable to obtain dependent job list',18,-1,@jobid, @MasterJobID)
			RETURN -1
	 	END
		Set @ncount = 0
		Select @JobCount =Count(1) From @depJobList
		While (@ncount < @JobCount )
		Begin
			Set @ncount = @ncount+1
			Select @depjobid = JobID, @machineobjid=MachineObjID, @c_status=Status From @depJobList Where RowID = @ncount
/*			Exec @rc = dbo.UpdateJobInfo @depjobid, @versid, @param, @sched, @ds, @advance, @actiondef
			IF (@@ERROR<>0 OR @rc <0)	        
			BEGIN
			        ROLLBACK TRANSACTION UpdateJobInfo
			        COMMIT TRANSACTION UpdateJobInfo
				RAISERROR('UpdateJobInfo: (jobid %d):failed to Update Job Info for dependent job %d',18,-1,@jobid, @depjobid)
				RETURN @rc
		 	END
		End
*/		    IF EXISTS(SELECT * FROM dbo.SExRight S, dbo.SUserRole R WHERE S.RoleID = R.RoleID AND MachineObjID = @machineobjid AND RightID = 1002 AND UserName=USER_NAME())/*SECRIGHT_JOBSEXISTING_STARTSTOPCLOSE*/
			  BEGIN
			      ROLLBACK TRANSACTION UpdateJobInfo
			      COMMIT TRANSACTION UpdateJobInfo
			      RAISERROR('UpdateJobInfo: User does not have the right to change the property of the jobs on the machine with machineobjid equal to %d.', 18, -1, @machineobjid)
			      RETURN -1023
			  END
			  EXEC nq_time @mt output
			  if (@w_status & 0x01000000 = 0)  -- parent has no action 
			   SELECT @c_status = @c_status & 0xFEFFFFFF
			  SELECT @c_status = (CASE WHEN (@c_status & 1) = 1 THEN (@c_status | 0x10000000) ELSE @c_status END)
			  UPDATE  dbo.Job
			    SET PropID = @propid, 
			   Status = @c_status, 
			   ModificationTime = @mt
			    WHERE JobID = @depjobid -- no need to filter on Job.Status
			  IF (@@ERROR <>0)
			  BEGIN
			   ROLLBACK TRANSACTION UpdateJobInfo
			   COMMIT TRANSACTION UpdateJobInfo
			   RAISERROR('UpdateJobInfo: cannot update Job Prop and Status for jobid = %d.', 18, -1, @jobid)
			   RETURN -1
			  END
		 END
	End	
END
EXEC @rc = set_parentjobrecountstatus @parentjobid, 1
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
  ROLLBACK TRANSACTION UpdateJobInfo
  COMMIT TRANSACTION UpdateJobInfo
    RAISERROR('UpdateJobInfo: set_parentjobrecountstatus failed, jobid %d',18,-1,@parentjobid)
END
IF (@nq_debug = 1)
BEGIN
 EXEC dbo.verifyJob @jobid, 'CreateChildJob'
 IF (@@trancount = 0) -- encounter deadlock just return -1
 BEGIN
  RETURN -1
 END
END
/* Starting: ENG207796 TextPt Cleanup code */
SELECT @parent_job_id = ParentJobID FROM dbo.Job WHERE JobID = @jobid
IF (@@ERROR <> 0)
BEGIN
 RAISERROR('UpdateJobInfo: Error while retrieveing ParentJobID from dbo.Job for JobID = %d', 18, -1, @jobid)
 RETURN -1
END
IF(@parent_job_id IS NULL) --we are changing properties of parent job id
BEGIN
  INSERT INTO #PropIDsFinal SELECT PropID FROM dbo.Job WHERE ParentJobID = @jobid
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting PropID in #PropIDsFinal', 18, -1)
    RETURN -1
  END 
  INSERT INTO #PropIDsFinal SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @jobid
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting PropID in #PropIDsFinal', 18, -1)
    RETURN -1
  END 
  INSERT INTO #TextPtIDsFinal SELECT DataSourceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @jobid)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting DataSourceXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT DataSourceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @jobid)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting DataSourceXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT ParameterXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @jobid)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting ParameterXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT ParameterXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @jobid) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting ParameterXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT ScheduleXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @jobid)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting ScheduleXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT ScheduleXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @jobid)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting ScheduleXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT AdvanceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @jobid)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting AdvanceXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT AdvanceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @jobid) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting AdvanceXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT ActionDefXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @jobid)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting ActionDefXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT ActionDefXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @jobid)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting ActionDefXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT PrivateObjListXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @jobid) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting PrivateObjListXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT PrivateObjListXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @jobid) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting PrivateObjListXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT DiscoveryXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @jobid) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting DiscoveryXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT DiscoveryXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @jobid) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting DiscoveryXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
END
ELSE
BEGIN
  INSERT INTO #PropIDsFinal SELECT PropID FROM dbo.Job WHERE ParentJobID = @parent_job_id
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting PropID in #PropIDsFinal', 18, -1)
    RETURN -1
  END 
  INSERT INTO #PropIDsFinal SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @parent_job_id
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting PropID in #PropIDsFinal', 18, -1)
    RETURN -1
  END 
  INSERT INTO #TextPtIDsFinal SELECT DataSourceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @parent_job_id)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting DataSourceXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT DataSourceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @parent_job_id)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting DataSourceXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT ParameterXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @parent_job_id) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting ParameterXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END  
  INSERT INTO #TextPtIDsFinal SELECT ParameterXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @parent_job_id) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting ParameterXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END  
  INSERT INTO #TextPtIDsFinal SELECT ScheduleXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @parent_job_id)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting ScheduleXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT ScheduleXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @parent_job_id)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting ScheduleXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT AdvanceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @parent_job_id) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting AdvanceXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT AdvanceXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @parent_job_id) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting AdvanceXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT ActionDefXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @parent_job_id)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting ActionDefXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT ActionDefXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @parent_job_id)
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting ActionDefXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT PrivateObjListXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @parent_job_id) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting PrivateObjListXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT PrivateObjListXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @parent_job_id) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting PrivateObjListXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT DiscoveryXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.Job WHERE ParentJobID = @parent_job_id) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting DiscoveryXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
  INSERT INTO #TextPtIDsFinal SELECT DiscoveryXMLPt FROM dbo.Props WHERE PropID IN (SELECT PropID FROM dbo.ParentJobProperty WHERE JobID = @parent_job_id) 
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('UpdateJobInfo: Error while inserting DiscoveryXMLPt in #TextPtIDsFinal', 18, -1)
    RETURN -1
  END
END
DELETE FROM #PropIDsFinal WHERE PropID IS NULL
IF (@@ERROR <> 0)
BEGIN
    RAISERROR('UpdateJobInfo: Error during deleting null records from #PropIDsFinal', 18, -1)
    RETURN -1
END
DELETE FROM #PropIDs WHERE PropID IS NULL
IF (@@ERROR <> 0)
BEGIN
    RAISERROR('UpdateJobInfo: Error during deleting null records from #PropIDs', 18, -1)
    RETURN -1
END
DELETE FROM #TextPtIDsFinal WHERE TextPointerID IS NULL
IF (@@ERROR <> 0)
BEGIN
    RAISERROR('UpdateJobInfo: Error during deleting null records from #TextPtIDsFinal', 18, -1)
    RETURN -1
END
DELETE FROM #TextPtIDs WHERE TextPointerID IS NULL
IF (@@ERROR <> 0)
BEGIN
    RAISERROR('UpdateJobInfo: Error during deleting null records from #TextPtIDs', 18, -1)
    RETURN -1
END
DELETE FROM #PropIDs WHERE PropID IN (SELECT PropID FROM #PropIDsFinal)
IF (@@ERROR <> 0)
BEGIN
    RAISERROR('UpdateJobInfo: Error during deleting records which are valid from #PropIDs', 18, -1)
    RETURN -1
END
DELETE FROM #TextPtIDs WHERE TextPointerID IN (SELECT TextPointerID FROM #TextPtIDsFinal)
IF (@@ERROR <> 0)
BEGIN
    RAISERROR('UpdateJobInfo: Error during deleting records which are valid from #TextPtIDs', 18, -1)
    RETURN -1
END
DELETE FROM dbo.Props WHERE PropID IN (SELECT PropID FROM #PropIDs)
IF (@@ERROR <> 0)
BEGIN
    RAISERROR('UpdateJobInfo: Error during deleting records which are valid from dbo.Props', 18, -1)
    RETURN -1
END
DELETE FROM dbo.TextPt WHERE TextPointerID IN (SELECT TextPointerID FROM #TextPtIDs)
IF (@@ERROR <> 0)
BEGIN
    RAISERROR('UpdateJobInfo: Error during deleting records which are valid from dbo.TextPt', 18, -1)
    RETURN -1
END
DROP TABLE #PropIDs
IF (@@ERROR <> 0)
BEGIN
    RAISERROR('UpdateJobInfo: Error while dropping #PropIDs', 18, -1)
    RETURN -1
END
DROP TABLE #TextPtIDs
IF (@@ERROR <> 0)
BEGIN
    RAISERROR('UpdateJobInfo: Error while dropping #TextPtIDs', 18, -1)
    RETURN -1
END
DROP TABLE #PropIDsFinal
IF (@@ERROR <> 0)
BEGIN
    RAISERROR('UpdateJobInfo: Error while dropping #PropIDsFinal', 18, -1)
    RETURN -1
END
DROP TABLE #TextPtIDsFinal
IF (@@ERROR <> 0)
BEGIN
    RAISERROR('UpdateJobInfo: Error while dropping #TextPtIDsFinal', 18, -1)
    RETURN -1
END
/* Ending: ENG207796 TextPt Cleanup code */
COMMIT TRANSACTION UpdateJobInfo
RETURN 0

GO


