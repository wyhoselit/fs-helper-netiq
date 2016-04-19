IF OBJECT_ID ( 'dbo.PropagateKSToJob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[PropagateKSToJob]
GO


CREATE PROCEDURE [dbo].[PropagateKSToJob]
	@vksid int,	
	@datasource int, 
	@parameter int, 
	@schedule int,
	@advanced int,
	@action int,
	@script int,
	@versid int,
	@jobtype int = NULL 
WITH ENCRYPTION
AS






IF (@jobtype = 1)
BEGIN
	SET @datasource = 1
	SET @parameter	= 1
	SET @schedule 	= 1
	SET @advanced 	= 1
	SET @action 	= 1
	SET @script 	= 1
END
CREATE TABLE #jobid (
	JobID int NOT NULL,
	ParentJobID int NOT NULL,
	VirtualJobID int NULL,
	VersID int NOT NULL,
	PropID int NOT NULL,
	MachineObjID int NOT NULL,
	)
CREATE TABLE #parentjobid (
	ParentJobID int NOT NULL,
	VersID int NOT NULL,
	PropID int NOT NULL
	)
DECLARE @ksname varchar(256) 
DECLARE @rc int
DECLARE @mt int,@ksid int
DECLARE @stime int, @pidx int
DECLARE @dspt int
DECLARE @parampt int
DECLARE @schedpt int
DECLARE @actionpt int
DECLARE @scriptpt int
DECLARE @advancept int
DECLARE @parentjobid int
DECLARE @propid int
DECLARE @virtualjobid int
exec master..nqp_sp_try 'PropagateKSToJob', @pidx output, @stime output
EXEC master..nq_time @mt output

BEGIN TRANSACTION PropagateKSToJob
SAVE TRANSACTION PropagateKSToJob

SELECT @ksname = Name 
	FROM dbo.VirtualKS 
	WHERE VirtualKSID = @vksid
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION PropagateKSToJob
	COMMIT TRANSACTION PropagateKSToJob
	exec master..nqp_sp_error @pidx
	RAISERROR('PropagateKSToJob: Error retrieving the KSName for VKSID = %d and VersID = %d', 18, -1, @vksid, @versid)
	RETURN -1
END
IF (@jobtype IS NULL)
BEGIN  
	INSERT #jobid (JobID, ParentJobID, VersID, PropID, VirtualJobID,MachineObjID)
		SELECT DISTINCT JobID, ParentJobID, VersID, PropID, VirtualJobID,MachineObjID
		FROM dbo.Job 
		WHERE KSName = @ksname
		AND ParentJobID IS NOT NULL
		AND VersID = @versid
		AND Status&0x08000000 = 0
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToJob
		COMMIT TRANSACTION PropagateKSToJob
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToJob: failed to insert into #actionid for KSName = %s and VersID = %d', 18, -1, @ksname, @versid)
		RETURN -1
	END

	INSERT #jobid (JobID, ParentJobID, VersID, PropID, VirtualJobID,MachineObjID)
		SELECT DISTINCT A.JobID, A.JobID, A.VersID&@versid, C.PropID, A.VirtualJobID,A.MachineObjID
		FROM dbo.Job A , dbo.VirtualJob B , dbo.ParentJobProperty C
		WHERE A.KSName = @ksname
		AND A.ParentJobID IS NULL
		AND (A.VersID & @versid) = @versid
		AND A.VirtualJobID = B.VirtualJobID
		AND B.MonitoringPolicyID IS NOT NULL
		AND C.JobID = A.JobID
		AND C.VersID = @versid
		AND A.Status & 0x08000000 = 0x08000000
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToJob
		COMMIT TRANSACTION PropagateKSToJob
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToJob: failed to insert into #actionid for KSName = %s and VersID = %d', 18, -1, @ksname, @versid)
		RETURN -1
	END
END
IF (@jobtype IS NOT NULL)
BEGIN  
	INSERT #jobid (JobID, ParentJobID, VersID, PropID, VirtualJobID,MachineObjID)
		SELECT DISTINCT A.JobID, A.ParentJobID, A.VersID, A.PropID, A.VirtualJobID,A.MachineObjID
		FROM dbo.Job A , dbo.VirtualJob B 
		WHERE A.KSName = @ksname
		AND A.ParentJobID IS NOT NULL
		AND A.VersID = @versid
		AND A.VirtualJobID = B.VirtualJobID
		AND B.MonitoringPolicyID IS NOT NULL
		AND A.Status&0x08000000 = 0
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToJob
		COMMIT TRANSACTION PropagateKSToJob
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToJob: failed to insert into #actionid for KSName = %s and VersID = %d', 18, -1, @ksname, @versid)
		RETURN -1
	END

	INSERT #jobid (JobID, ParentJobID, VersID, PropID, VirtualJobID,MachineObjID)
		SELECT DISTINCT A.JobID, A.JobID, A.VersID&@versid, C.PropID, A.VirtualJobID,A.MachineObjID
		FROM dbo.Job A , dbo.VirtualJob B , dbo.ParentJobProperty C
		WHERE A.KSName = @ksname
		AND A.ParentJobID IS NULL
		AND (A.VersID & @versid) = @versid
		AND A.VirtualJobID = B.VirtualJobID
		AND B.MonitoringPolicyID IS NOT NULL
		AND C.JobID = A.JobID
		AND C.VersID = @versid
		AND A.Status & 0x08000000 = 0x08000000
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToJob
		COMMIT TRANSACTION PropagateKSToJob
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToJob: failed to insert into #actionid for KSName = %s and VersID = %d', 18, -1, @ksname, @versid)
		RETURN -1
	END
END
IF NOT EXISTS (SELECT * FROM #jobid)	
BEGIN
	COMMIT TRANSACTION PropagateKSToJob
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
END



INSERT #parentjobid (ParentJobID,VersID,PropID)
SELECT DISTINCT A.JobID,A.VersID,A.PropID FROM
	dbo.ParentJobProperty as A INNER JOIN #jobid as B
	ON A.JobID = B.ParentJobID AND A.VersID = B.VersID
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION PropagateKSToJob
	COMMIT TRANSACTION PropagateKSToJob
	exec master..nqp_sp_error @pidx
	RAISERROR('PropagateKSToJob: failed to insert into #parentjobid for KSName = %s and VersID = %d', 18, -1, @ksname, @versid)
	RETURN -1

END
	

DECLARE @pt int
SELECT @dspt = NULL, @parampt = NULL, @schedpt = NULL, @actionpt = NULL, @advancept = NULL
IF (@datasource = 1) 
BEGIN	
	SET @pt = NULL
	SELECT @pt = KSDataSourceXMLPt 
		FROM dbo.KS 
		WHERE VirtualKSID = @vksid
		AND VersID = @versid
	IF (@@ERROR<>0) OR (@@ROWCOUNT<>1) 
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToJob
		COMMIT TRANSACTION PropagateKSToJob
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToJob: Error retrieving KSDataSourceXMLPt for VKSID = %d, VersID = %d', 18, -1, @vksid, @versid)
		RETURN -1
	END
	EXEC @rc = dbo.CreateTextPtID @pt, @dspt OUTPUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToJob
		COMMIT TRANSACTION PropagateKSToJob
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToJob: Error executing CreateTextPtID for DataSource', 18, -1)
		RETURN -1
	END
END
IF (@parameter = 1) 
BEGIN	
	SET @pt = NULL
	SELECT @ksid = KSID,@pt = KSParameterXMLPt 
		FROM dbo.KS 
		WHERE VirtualKSID = @vksid
		AND VersID = @versid
	IF (@@ERROR<>0) OR (@@ROWCOUNT<>1) 
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToJob
		COMMIT TRANSACTION PropagateKSToJob
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToJob: Error retrieving KSParameterXMLPt for VKSID = %d, VersID = %d', 18, -1, @vksid, @versid)
		RETURN -1
	END
	EXEC @rc = dbo.CreateTextPtID @pt, @parampt OUTPUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToJob
		COMMIT TRANSACTION PropagateKSToJob
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToJob: Error executing CreateTextPtID for Parameter', 18, -1)
		RETURN -1
	END
END
IF (@schedule = 1) 
BEGIN	
	SET @pt = NULL
	SELECT @pt = KSScheduleXMLPt 
		FROM dbo.KS 
		WHERE VirtualKSID = @vksid
		AND VersID = @versid
	IF (@@ERROR<>0) OR (@@ROWCOUNT<>1) 
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToJob
		COMMIT TRANSACTION PropagateKSToJob
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToJob: Error retrieving KSScheduleXMLPt for VKSID = %d, VersID = %d', 18, -1, @vksid, @versid)
		RETURN -1
	END
	EXEC @rc = dbo.CreateTextPtID @pt, @schedpt OUTPUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToJob
		COMMIT TRANSACTION PropagateKSToJob
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToJob: Error executing CreateTextPtID for Schedule', 18, -1)
		RETURN -1
	END
END
IF (@advanced = 1) 
BEGIN	
	SET @pt = NULL
	SELECT @pt = KSAdvancedXMLPt 
		FROM dbo.KS 
		WHERE VirtualKSID = @vksid
		AND VersID = @versid
	IF (@@ERROR<>0) OR (@@ROWCOUNT<>1) 
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToJob
		COMMIT TRANSACTION PropagateKSToJob
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToJob: Error retrieving KSAdvancedXMLPt for VKSID = %d, VersID = %d', 18, -1, @vksid, @versid)
		RETURN -1
	END
	EXEC @rc = dbo.CreateTextPtID @pt, @advancept OUTPUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToJob
		COMMIT TRANSACTION PropagateKSToJob
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToJob: Error executing CreateTextPtID for Advanced', 18, -1)
		RETURN -1
	END
END
IF (@action = 1) 
BEGIN	
	SET @pt = NULL
	SELECT @pt = KSActionXMLPt 
		FROM dbo.KS 
		WHERE VirtualKSID = @vksid
		AND VersID = @versid
	IF (@@ERROR<>0) OR (@@ROWCOUNT<>1) 
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToJob
		COMMIT TRANSACTION PropagateKSToJob
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToJob: Error retrieving KSActionXMLPt for VKSID = %d, VersID = %d', 18, -1, @vksid, @versid)
		RETURN -1
	END
	EXEC @rc = dbo.CreateTextPtID @pt, @actionpt OUTPUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToJob
		COMMIT TRANSACTION PropagateKSToJob
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToJob: Error executing CreateTextPtID for Action', 18, -1)
		RETURN -1
	END



	SELECT @rc = 1 FROM dbo.tmp_actions (TABLOCKX)
	IF (@@ERROR <> 0) 
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToJob
		COMMIT TRANSACTION PropagateKSToJob
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToJob: Error executing CreateTextPtID for Action', 18, -1)
		RETURN -1
	END
	EXEC @rc = dbo.CreateActionListFromActionDefXML @actionpt, @versid
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToJob
		COMMIT TRANSACTION PropagateKSToJob
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToJob: Error executing CreateTextPtID for Action', 18, -1)
		RETURN -1
	END

	DECLARE @w_versid int
	DECLARE parentjob_cursor CURSOR FOR
		SELECT DISTINCT ParentJobID, VirtualJobID, VersID FROM #jobid 
	OPEN parentjob_cursor
	FETCH NEXT FROM parentjob_cursor INTO @parentjobid, @virtualjobid, @w_versid
	WHILE (@@FETCH_STATUS = 0)
	BEGIN

		
		UPDATE dbo.ParameterOverrides 
			SET status = status | dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED')
		WHERE entityid = @parentjobid AND 
			entitytype = dbo.MPex_fnGetEntityType(N'Job') AND
			actionkp != '' 
			AND (status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED') = 0)
		IF (@@ERROR<>0)
		BEGIN
			DEALLOCATE parentjob_cursor
			ROLLBACK TRANSACTION PropagateKSToJob
			COMMIT TRANSACTION PropagateKSToJob
			exec master..nqp_sp_error @pidx
			RAISERROR('PropagateKSToJob: Error deleting parent overrides for Action', 18, -1)
			RETURN -1
		END	
		
		
		UPDATE dbo.ParameterOverrides 
			SET status = status | dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED')
		WHERE parentjobid = @parentjobid AND 
			entitytype = dbo.MPex_fnGetEntityType(N'Job') AND
			actionkp != '' 
			AND (status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED') = 0)
		IF (@@ERROR<>0)
		BEGIN
			DEALLOCATE parentjob_cursor
			ROLLBACK TRANSACTION PropagateKSToJob
			COMMIT TRANSACTION PropagateKSToJob
			exec master..nqp_sp_error @pidx
			RAISERROR('PropagateKSToJob: Error deleting child overrides for Action', 18, -1)
			RETURN -1
		END
		
		EXEC @rc = dbo.CreateActionFromActionList @parentjobid, @virtualjobid, @w_versid
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			DEALLOCATE parentjob_cursor
			ROLLBACK TRANSACTION PropagateKSToJob
			COMMIT TRANSACTION PropagateKSToJob
			exec master..nqp_sp_error @pidx
			RAISERROR('PropagateKSToJob: Error executing CreateTextPtID for Action', 18, -1)
			RETURN -1
		END
		FETCH NEXT FROM parentjob_cursor INTO @parentjobid, @virtualjobid, @w_versid
	END
	DEALLOCATE parentjob_cursor

END

UPDATE dbo.Props
	SET 	DataSourceXMLPt = (CASE WHEN @dspt IS NOT NULL THEN @dspt ELSE DataSourceXMLPt END),
	ParameterXMLPt = (CASE WHEN @parampt IS NOT NULL THEN @parampt ELSE ParameterXMLPt END),
	ScheduleXMLPt = (CASE WHEN @schedpt IS NOT NULL THEN @schedpt ELSE ScheduleXMLPt END),
	AdvanceXMLPt = (CASE WHEN @advancept IS NOT NULL THEN @advancept ELSE AdvanceXMLPt END),
	ActionDefXMLPt = (CASE WHEN @actionpt IS NOT NULL THEN @actionpt ELSE ActionDefXMLPt END)
	FROM dbo.Props A, #jobid B
	WHERE A.PropID = B.PropID
IF (@@ERROR<>0) 
BEGIN
	ROLLBACK TRANSACTION PropagateKSToJob
	COMMIT TRANSACTION PropagateKSToJob
	exec master..nqp_sp_error @pidx
	RAISERROR('PropagateKSToJob: Error updating dbo.Props based off of KSs', 18, -1)
	RETURN -1
END



UPDATE dbo.Props
	SET 	DataSourceXMLPt = (CASE WHEN @dspt IS NOT NULL THEN @dspt ELSE DataSourceXMLPt END),
	ParameterXMLPt = (CASE WHEN @parampt IS NOT NULL THEN @parampt ELSE ParameterXMLPt END),
	ScheduleXMLPt = (CASE WHEN @schedpt IS NOT NULL THEN @schedpt ELSE ScheduleXMLPt END),
	AdvanceXMLPt = (CASE WHEN @advancept IS NOT NULL THEN @advancept ELSE AdvanceXMLPt END),
	ActionDefXMLPt = (CASE WHEN @actionpt IS NOT NULL THEN @actionpt ELSE ActionDefXMLPt END)
	FROM dbo.Props as A INNER JOIN #parentjobid as B
	ON A.PropID = B.PropID
	WHERE 
	B.PropID NOT IN (SELECT PropID FROM #jobid)
IF (@@ERROR<>0) 
BEGIN
	ROLLBACK TRANSACTION PropagateKSToJob
	COMMIT TRANSACTION PropagateKSToJob
	exec master..nqp_sp_error @pidx
	RAISERROR('PropagateKSToJob: Error updating dbo.Props for parents based off of KSs', 18, -1)
	RETURN -1
END




IF (@parameter = 1)
BEGIN

	UPDATE dbo.ParameterOverrides 
		SET status = status | dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED')
	WHERE (entityid in (select JobID from #jobid) OR entityid in (select ParentJobID from #parentjobid)) 
		AND versid = @versid AND
		actionkp = '' 
		AND entitytype = dbo.MPex_fnGetEntityType(N'Job')
		AND (status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED') = 0)
	IF (@@ERROR<>0) 
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToJob
		COMMIT TRANSACTION PropagateKSToJob
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToJob: Error deleting old overrides for KS', 18, -1)
		RETURN -1
	END		

	INSERT dbo.ParameterOverrides(entityid,versid,entitytype,actionkp,
				ksname,propname,proptype,objid,status,valuestamp,
				parentjobid,paramindex,ksgname)
	SELECT A.JobID,@versid,dbo.MPex_fnGetEntityType(N'Job'),'',
				B.ksname,B.propname,B.proptype,A.MachineObjID,0,NULL,
				A.ParentJobID,B.paramindex,NULL
	FROM #jobid as A CROSS JOIN 
	(SELECT ksname,propname,proptype,paramindex FROM ParameterOverrides
		WHERE entityid = @ksid AND versid = @versid AND 
		entitytype = dbo.MPex_fnGetEntityType(N'Ks') AND
		(status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED') = 0))  as B
	IF (@@ERROR<>0) 
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToJob
		COMMIT TRANSACTION PropagateKSToJob
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToJob: Error creating new overrides for child job for KSs', 18, -1)
		RETURN -1
	END	
	INSERT dbo.ParameterOverrides(entityid,versid,entitytype,actionkp,
				ksname,propname,proptype,objid,status,valuestamp,
				parentjobid,paramindex,ksgname)
	SELECT A.ParentJobID,@versid,dbo.MPex_fnGetEntityType(N'Job'),'',
				B.ksname,B.propname,B.proptype,NULL,0,NULL,
				NULL,B.paramindex,NULL
	FROM #parentjobid as A CROSS JOIN 
	(SELECT ksname,propname,proptype,paramindex FROM ParameterOverrides 
		WHERE entityid = @ksid AND versid = @versid AND 
		entitytype = dbo.MPex_fnGetEntityType(N'Ks') AND
		(status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED') = 0)) as B
	IF (@@ERROR<>0) 
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToJob
		COMMIT TRANSACTION PropagateKSToJob
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToJob: Error creating new overrides for parent job for KS', 18, -1)
		RETURN -1
	END	
END
IF (@script = 1) 
BEGIN  
	DECLARE @w_scriptxmlpt int
	DECLARE @scriptxmlpt int
	DECLARE @buildid varchar(20)
	DECLARE @sourceid int

	SELECT @w_scriptxmlpt = B.KSScriptXMLPt , @buildid = A.BuildID, @sourceid = A.SourceID
		FROM dbo.KS A , dbo.KSScript B 
		WHERE A.VirtualKSID = @vksid
		AND A.VersID = @versid
		AND A.KSID = B.KSID
		AND B.VersID = @versid
	IF (@@ERROR<>0) OR (@@ROWCOUNT<>1) 
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToJob
		COMMIT TRANSACTION PropagateKSToJob
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToJob: Error retrieving KSScriptXMLPt for VKSID = %d, VersID = %d', 18, -1, @vksid, @versid)
		RETURN -1
	END
	EXEC @rc = dbo.CreateTextPtID @w_scriptxmlpt, @scriptxmlpt OUTPUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToJob
		COMMIT TRANSACTION PropagateKSToJob
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToJob: Error executing CreateTextPtID for Script', 18, -1)
		RETURN -1
	END
	UPDATE dbo.ParentJobScript
		SET JobScriptXMLPt = @scriptxmlpt
		FROM dbo.ParentJobScript A, #jobid B
		WHERE A.JobID = B.ParentJobID
		AND A.VersID = B.VersID
	IF (@@ERROR<>0) 
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToJob
		COMMIT TRANSACTION PropagateKSToJob
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToJob: Error updating ParentJobScript for child actions', 18, -1)
		RETURN -1
	END
END
DECLARE @jobid int
DECLARE updatejobcount_cursor CURSOR FOR
	SELECT DISTINCT B.JobID FROM dbo.Job A, #jobid B WHERE A.JobID = B.JobID AND A.Status & 0x08000001 = 0x1 AND A.ParentJobID IS NOT NULL
OPEN updatejobcount_cursor 
IF (@@ERROR<>0) 
BEGIN
	ROLLBACK TRANSACTION PropagateKSToJob
	COMMIT TRANSACTION PropagateKSToJob
	DEALLOCATE updatejobcount_cursor 
	exec master..nqp_sp_error @pidx
	RAISERROR('PropagateKSToJob: Error updatejobcount_cursor', 18, -1)
	RETURN -1
END
FETCH NEXT FROM updatejobcount_cursor INTO @jobid
WHILE (@@FETCH_STATUS = 0)
BEGIN
	EXEC @rc = dbo.UpdateJobCountEx @jobid, -1
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		DEALLOCATE updatejobcount_cursor 
		ROLLBACK TRANSACTION PropagateKSToJob
		COMMIT TRANSACTION PropagateKSToJob
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToJob: Error executing UpdateJobCountEx for JobID = %d', 18, -1, @jobid)
		RETURN -1
	END
	FETCH NEXT FROM updatejobcount_cursor INTO @jobid
END
DEALLOCATE updatejobcount_cursor 
UPDATE dbo.Job
	SET Status = CASE WHEN Status & 0x1 = 0x1 THEN (Status & 0xFFFF8000) | 0x10000008 ELSE Status END,
	
	BuildID = CASE WHEN @script = 1 THEN @buildid ELSE BuildID END,
	SourceID = CASE WHEN @script = 1 THEN @sourceid ELSE SourceID END
	FROM dbo.Job A, #jobid B 				
	WHERE A.JobID = B.JobID
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION PropagateKSToJob
	COMMIT TRANSACTION PropagateKSToJob
	exec master..nqp_sp_error @pidx
	RAISERROR('PropagateKSToJob: Error pause peding and restarting Jobs', 18, -1)
	RETURN -1
END
UPDATE dbo.Job
	SET Status = Status | 0x00000800,
	
	BuildID = CASE WHEN @script = 1 THEN @buildid ELSE BuildID END,
	SourceID = CASE WHEN @script = 1 THEN @sourceid ELSE SourceID END
	FROM dbo.Job A, #jobid B 		
	WHERE A.JobID = B.ParentJobID
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION PropagateKSToJob
	COMMIT TRANSACTION PropagateKSToJob
	exec master..nqp_sp_error @pidx
	RAISERROR('PropagateKSToJob: Set parent jobs status to re-count failed.', 18, -1)
	RETURN -1
END
COMMIT TRANSACTION PropagateKSToJob
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


