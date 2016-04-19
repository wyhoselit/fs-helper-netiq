IF OBJECT_ID ( 'dbo.CreateActionFromActionList', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateActionFromActionList]
GO




CREATE PROCEDURE [dbo].[CreateActionFromActionList] 
	@parentjobid int, 
	@virtualjobid int, 	
	@versid int		
WITH ENCRYPTION
AS

DECLARE @nq_debug int
DECLARE @mt int
DECLARE @now int
DECLARE @stime int, @pidx int
DECLARE @rc int
DECLARE @versid_action int


IF (dbo.IsSingleVersID(@versid) = 0) 
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionFromActionList: @versid cannot be bit combination %d',
		18,-1,@versid)
	RETURN -1
END

CREATE TABLE #jobid (
	JobID int NOT NULL,
	MachineObjID int NOT NULL
	)
CREATE TABLE #actionid (
	ActionID int NOT NULL
	)
CREATE TABLE #parentactionid (
	ParentActionID int NOT NULL
	)
CREATE TABLE #parentactionid2 (
	ParentActionID int NOT NULL
	)

exec master..nqp_sp_try 'CreateActionFromActionList', @pidx output, @stime output
EXEC master..nq_time @mt output
EXEC master..nq_now @now output

EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	IF (@nq_debug=1)
		RAISERROR('failed dbo.GetGlobalPref 9999; @rc %d.', 18, -1, @rc)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

BEGIN TRANSACTION CreateActionFromActionList
SAVE TRANSACTION CreateActionFromActionList

INSERT #jobid (JobID,MachineObjID)
	SELECT DISTINCT JobID ,MachineObjID
	FROM dbo.Job
	WHERE ParentJobID = @parentjobid
	AND VersID = @versid
	AND Status&0x08000000 = 0
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CreateActionFromActionList
	COMMIT TRANSACTION CreateActionFromActionList
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionFromActionList: Failed to insert Children JobID into #jobid ', 18,-1)
	RETURN -1
END
INSERT #actionid (ActionID)
	SELECT DISTINCT A.ActionID
	FROM dbo.ActionTmpl A, #jobid B
	WHERE A.OwnerJobID = B.JobID
IF (@@ERROR <> 0) 
BEGIN
	ROLLBACK TRANSACTION CreateActionFromActionList
	COMMIT TRANSACTION CreateActionFromActionList
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionFromActionList: Failed to insert ActionID into #actionid', 18,-1)
	RETURN -1
END
INSERT #parentactionid2 (ParentActionID)
	SELECT DISTINCT ParentActionID
	FROM dbo.ActionTmpl A, #actionid B
	WHERE A.ActionID = B.ActionID





DECLARE @strict_scheme int
EXEC @rc = GetActionScheme @strict_scheme OUT, @parentjobid
IF (@rc <> 0 OR @@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CreateActionFromActionList
	COMMIT TRANSACTION CreateActionFromActionList
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionFromActionList: Failed to getActionScheme for parent job %d', 18,-1, @parentjobid)
	RETURN -1
END

IF (@strict_scheme = 0) 
BEGIN
	INSERT #parentactionid2 (ParentActionID)
		SELECT ActionID
		FROM dbo.ActionTmpl
		WHERE OwnerJobID = @parentjobid
	
	
	
	
END
ELSE 
BEGIN
	
	
	INSERT #parentactionid2 (ParentActionID)
		SELECT A.ActionID
		FROM dbo.ActionTmpl A, dbo.ActionParentProperty PP, dbo.Props P
		WHERE A.OwnerJobID = @parentjobid
		AND A.ActionID = PP.ActionID
		AND PP.PropID = P.PropID
		AND P.ReservedInteger2 = @versid
END
IF (@@ERROR <> 0) 
BEGIN
	ROLLBACK TRANSACTION CreateActionFromActionList
	COMMIT TRANSACTION CreateActionFromActionList
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionFromActionList: Failed to insert ParentActionID into #parentactionid2', 18,-1)
	RETURN -1
END
INSERT #parentactionid (ParentActionID)
	SELECT DISTINCT ParentActionID
	FROM #parentactionid2
IF (@@ERROR <> 0) 
BEGIN
	ROLLBACK TRANSACTION CreateActionFromActionList
	COMMIT TRANSACTION CreateActionFromActionList
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionFromActionList: Failed to insert ParentActionID into #parentactionid', 18,-1)
	RETURN -1
END

DELETE dbo.ActionBaseScript
	FROM dbo.ActionBaseScript A, #actionid B
	WHERE A.ActionID = B.ActionID
IF (@@ERROR <> 0) 
BEGIN
	ROLLBACK TRANSACTION CreateActionFromActionList
	COMMIT TRANSACTION CreateActionFromActionList
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionFromActionList: Failed to delete from ActionBaseScript via #actionid', 18,-1)
	RETURN -1
END
DELETE dbo.ActionTmpl
	FROM dbo.ActionTmpl A, #actionid B
	WHERE A.ActionID = B.ActionID
IF (@@ERROR <> 0) 
BEGIN
	ROLLBACK TRANSACTION CreateActionFromActionList
	COMMIT TRANSACTION CreateActionFromActionList
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionFromActionList: Failed to delete from ActionTmpl via #actionid', 18,-1)
	RETURN -1
END






IF (@versid < 4)	
			
BEGIN
	DELETE dbo.ActionBaseScript
		FROM dbo.ActionBaseScript A, #parentactionid B
		WHERE A.ActionID = B.ParentActionID
		AND A.VersID = @versid
	IF (@@ERROR <> 0) 
	BEGIN
		ROLLBACK TRANSACTION CreateActionFromActionList
		COMMIT TRANSACTION CreateActionFromActionList
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromActionList: Failed to delete from ActionBaseScript via #parentactionid', 18,-1)
		RETURN -1
	END
	DELETE dbo.ActionParentProperty
		FROM dbo.ActionParentProperty A, #parentactionid B
		WHERE A.ActionID = B.ParentActionID
		AND A.VersID = @versid
	IF (@@ERROR <> 0) 
	BEGIN
		ROLLBACK TRANSACTION CreateActionFromActionList
		COMMIT TRANSACTION CreateActionFromActionList
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromActionList: Failed to delete from ActionParentProperty via #parentactionid', 18,-1)
		RETURN -1
	END
END
ELSE 
BEGIN
	DELETE dbo.ActionBaseScript
		FROM dbo.ActionBaseScript A, #parentactionid B
		WHERE A.ActionID = B.ParentActionID
		AND (A.VersID = @versid
		    OR A.VersID = 2) 
		    	
			
	IF (@@ERROR <> 0) 
	BEGIN
		ROLLBACK TRANSACTION CreateActionFromActionList
		COMMIT TRANSACTION CreateActionFromActionList
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromActionList: Failed to delete from ActionBaseScript via #parentactionid', 18,-1)
		RETURN -1
	END
	DELETE dbo.ActionParentProperty
		FROM dbo.ActionParentProperty A, #parentactionid B
		WHERE A.ActionID = B.ParentActionID
		AND (A.VersID = @versid
		    OR A.VersID = 2) 
	IF (@@ERROR <> 0) 
	BEGIN
		ROLLBACK TRANSACTION CreateActionFromActionList
		COMMIT TRANSACTION CreateActionFromActionList
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromActionList: Failed to delete from ActionParentProperty via #parentactionid', 18,-1)
		RETURN -1
	END
END

DELETE #parentactionid  
	FROM #parentactionid A, dbo.ActionParentProperty B
	WHERE A.ParentActionID = B.ActionID
IF (@@ERROR <> 0) 
BEGIN
	ROLLBACK TRANSACTION CreateActionFromActionList
	COMMIT TRANSACTION CreateActionFromActionList
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionFromActionList: Failed to delete from #parentactionid where multiple versions of the parentactionproperty exists', 18,-1)
	RETURN -1
END
DELETE dbo.ActionTmpl  
	FROM dbo.ActionTmpl A, #parentactionid B
	WHERE A.ActionID = B.ParentActionID 
IF (@@ERROR <> 0) 
BEGIN
	ROLLBACK TRANSACTION CreateActionFromActionList
	COMMIT TRANSACTION CreateActionFromActionList
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionFromActionList: Failed to delete from #parentactionid where multiple versions of the parentactionproperty exists', 18,-1)
	RETURN -1
END
UPDATE dbo.Job
	SET Status = CASE WHEN Status & 0x01000000 = 0x01000000 THEN Status ^ 0x01000000 ELSE Status END
	WHERE ParentJobID = @parentjobid 
	AND VersID = @versid
IF (@@ERROR <> 0) 
BEGIN
	ROLLBACK TRANSACTION CreateActionFromActionList
	COMMIT TRANSACTION CreateActionFromActionList
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionFromActionList: Failed to reset the HasAction status for ChildJobs to NOT', 18,-1)
	RETURN -1
END



IF NOT EXISTS (SELECT 1 FROM dbo.Job
	WHERE ParentJobID = @parentjobid AND Status & 0x09000000 = 0x01000000)
BEGIN
	IF (@@ERROR <> 0) 
	BEGIN
		ROLLBACK TRANSACTION CreateActionFromActionList
		COMMIT TRANSACTION CreateActionFromActionList
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromActionList: Failed to SELECT 1 FROM dbo.Job WHERE...', 18,-1)
		RETURN -1
	END
	UPDATE dbo.Job
		SET Status = Status & 0xFEFFFFFF
		WHERE JobID = @parentjobid 
END
IF (@@ERROR <> 0) 
BEGIN
	ROLLBACK TRANSACTION CreateActionFromActionList
	COMMIT TRANSACTION CreateActionFromActionList
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionFromActionList: Failed 2...', 18,-1)
	RETURN -1
END


DECLARE @newparentactionid int
DECLARE @newpropid int
DECLARE @actionparamid int
DECLARE @newparamid int
DECLARE @newscriptid int
DECLARE @scriptid int
DECLARE @langid int	
DECLARE @actionidx int
DECLARE @actionksname varchar(256)
DECLARE @actionlocation int
DECLARE @actksid int
DECLARE @parentjobks varchar(256)

DECLARE action_cursor CURSOR FOR
	SELECT actionidx, actionksname, status FROM dbo.tmp_actions
	
OPEN action_cursor
IF (@@ERROR <> 0) 
BEGIN
	DEALLOCATE action_cursor
	ROLLBACK TRANSACTION CreateActionFromActionList
	COMMIT TRANSACTION CreateActionFromActionList
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionFromActionList: Failed action_cursor', 18,-1)
	RETURN -1
END
FETCH NEXT FROM action_cursor INTO @actionidx, @actionksname, @actionlocation
WHILE (@@FETCH_STATUS=0)
BEGIN
	
	if (@actionlocation = 1) 
	BEGIN


		SET @versid_action = dbo.GetNTMSVersID()
		IF (@@ERROR<>0)
		BEGIN
			DEALLOCATE action_cursor
			ROLLBACK TRANSACTION CreateActionFromActionList
			COMMIT TRANSACTION CreateActionFromActionList
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateActionFromActionList: Failed to retrieve NT MS versID for the ActionKSName = %s', 18,-1, @actionksname)
			RETURN -1
		END
	END
	ELSE 
		SET @versid_action = @versid

	SELECT @actionparamid = KSParameterXMLPt 
		FROM dbo.KS
		WHERE Name = @actionksname
		
		
		AND VersID = @versid_action
	IF (@@ERROR <> 0) 
	BEGIN
		DEALLOCATE action_cursor
		ROLLBACK TRANSACTION CreateActionFromActionList
		COMMIT TRANSACTION CreateActionFromActionList
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromActionList: Failed to retrieve KSParameterXMLPt for the ActionKSName = %s and VersID = %d', 18,-1, @actionksname, @versid_action)
		RETURN -1
	END
	SELECT @scriptid = A.KSScriptXMLPt , @langid = A.LangID
		FROM dbo.KSScript A, dbo.KS B
		WHERE B.Name = @actionksname
		AND B.VersID = @versid_action
		AND A.KSID = B.KSID
		AND A.VersID = @versid_action 
	IF (@@ERROR <> 0) OR (@@ROWCOUNT <>1)
	BEGIN
		DEALLOCATE action_cursor
		ROLLBACK TRANSACTION CreateActionFromActionList
		COMMIT TRANSACTION CreateActionFromActionList
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromActionList: Failed to retrieve Script for the ActionKSName = %s and VersID = %d', 18,-1, @actionksname, @versid_action)
		RETURN -1
	END
	EXEC @rc = dbo.CreateTextPtID @actionparamid, @newparamid OUTPUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		DEALLOCATE action_cursor
		ROLLBACK TRANSACTION CreateActionFromActionList
		COMMIT TRANSACTION CreateActionFromActionList
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromActionList: Failed to execute CreateTextPtID for KSParameterXMLPt = %d for the ActionKSName = %s and VersID = %d', 18,-1, @actionparamid, @actionksname, @versid_action)
		RETURN -1
	END
	EXEC @rc = dbo.CreateTextPtID @scriptid, @newscriptid OUTPUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		DEALLOCATE action_cursor
		ROLLBACK TRANSACTION CreateActionFromActionList
		COMMIT TRANSACTION CreateActionFromActionList
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromActionList: Failed to execute CreateTextPtID for KSScriptID = %d for the ActionKSName = %s and VersID = %d', 18,-1, @scriptid, @actionksname, @versid_action)
		RETURN -1
	END
	EXEC @rc = dbo.CreatePropID NULL, @newparamid, NULL, NULL, NULL, NULL
	IF (@@ERROR<>0 OR @rc = -1 OR @rc IS NULL) 
	BEGIN
		DEALLOCATE action_cursor
		ROLLBACK TRANSACTION CreateActionFromActionList
		COMMIT TRANSACTION CreateActionFromActionList
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromActionList: Failed to execute CreatePropID for KSParameterXMLPt = %d for the ActionKSName = %s and VersID = %d', 18,-1, @actionparamid, @actionksname, @versid_action)
		RETURN -1
	END
	SET @newpropid = @rc  

	
	
	
	
	UPDATE dbo.Props
		SET ReservedInteger1 = @actionlocation,
		    ReservedInteger2 = @versid
		WHERE PropID = @newpropid
	IF (@@ERROR<>0)
	BEGIN
		DEALLOCATE action_cursor
		ROLLBACK TRANSACTION CreateActionFromActionList
		COMMIT TRANSACTION CreateActionFromActionList
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromActionList: Failed to execute UPDATE dbo.Props...for the ActionKSName = %s and VersID = %d', 18,-1, @actionparamid, @actionksname, @versid_action)
		RETURN -1
	END
	
	
	INSERT dbo.ActionTmpl (ActionName, OwnerJobID, ActionIdx, VirtualJobID, 
		LastSubmitTime, LastCompletionTime, ModificationTime)
		VALUES (@actionksname, @parentjobid, @actionidx, @virtualjobid,
		@now, NULL, @mt)
	IF (@@ERROR <> 0) 
	BEGIN
		DEALLOCATE action_cursor
		ROLLBACK TRANSACTION CreateActionFromActionList
		COMMIT TRANSACTION CreateActionFromActionList
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromActionList: Failed to insert into dbo.ActionTmpl the ParentActionJob; ActionKSName = %s', 18,-1, @actionksname)
		RETURN -1
	END
	SET @newparentactionid = @@IDENTITY
	
	INSERT dbo.ActionParentProperty (ActionID, VersID, PropID)
		VALUES (@newparentactionid, @versid_action, @newpropid)
	IF (@@ERROR <> 0) 
	BEGIN
		DEALLOCATE action_cursor
		ROLLBACK TRANSACTION CreateActionFromActionList
		COMMIT TRANSACTION CreateActionFromActionList
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromActionList: Failed to insert into dbo.ActionParentProperty the ParentActionJob; ActionKSName = %s', 18,-1, @actionksname)
		RETURN -1
	END
	INSERT dbo.ActionBaseScript (ActionID, VersID, LangID, ActionScriptXMLPt)
		VALUES (@newparentactionid, @versid_action, @langid, @newscriptid)
	IF (@@ERROR <> 0) 
	BEGIN
		DEALLOCATE action_cursor
		ROLLBACK TRANSACTION CreateActionFromActionList
		COMMIT TRANSACTION CreateActionFromActionList
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromActionList: Failed to insert into dbo.ActionBaseScript the ParentActionJob; ActionKSName = %s', 18,-1, @actionksname)
		RETURN -1
	END
	
	SELECT @actksid = KSID FROM dbo.KS WHERE Name = @actionksname
								AND VersID = @versid
	IF (@@ERROR <> 0)
	BEGIN
		DEALLOCATE action_cursor
		ROLLBACK TRANSACTION CreateActionFromActionList
		COMMIT TRANSACTION CreateActionFromActionList
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromActionList: Failed to get VirtualKSID for action ks %s', 18,-1, @actionksname)
		RETURN -1
	END
	IF (EXISTS(SELECT 1 FROM dbo.ParameterOverrides WHERE entityid = @actksid AND
					entitytype = dbo.MPex_fnGetEntityType(N'Ks')AND versid = @versid
					AND (status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED') = 0)))
	BEGIN
		
		SELECT @parentjobks = KSName FROM dbo.Job WHERE JobID = @parentjobid and VersID = @versid
		IF (@@ERROR <> 0)
		BEGIN
			DEALLOCATE action_cursor
			ROLLBACK TRANSACTION CreateActionFromActionList
			COMMIT TRANSACTION CreateActionFromActionList
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateActionFromActionList: Failed to get parentjob ks name %d', 18,-1, @parentjobid)
			RETURN -1 
		END
		
		INSERT dbo.ParameterOverrides (entityid,versid,entitytype,actionkp,
				ksname,propname,proptype,objid,status,valuestamp,
				parentjobid,paramindex,ksgname)
			SELECT @parentjobid as 'entityid',@versid,dbo.MPex_fnGetEntityType(N'Job') as 'entitytype'
				,@actionksname,@parentjobks as ksname,propname,proptype,0 as 'objid',
				status,null as 'valuestamp',null as 'parentjobid',
				paramindex,null as ksgname
			FROM dbo.ParameterOverrides 
			WHERE entityid = @actksid AND 
				entitytype = dbo.MPex_fnGetEntityType(N'Ks') AND versid = @versid
				AND (status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED') = 0)
		IF (@@ERROR <> 0)
		BEGIN
			DEALLOCATE action_cursor
			ROLLBACK TRANSACTION CreateActionFromActionList
			COMMIT TRANSACTION CreateActionFromActionList
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateActionFromActionList: Failed to create overrides for parent action ks %s', 18,-1, @actionksname)
			RETURN -1 
		END
		
	END

	INSERT dbo.ActionTmpl (ParentActionID, ActionName, OwnerJobID, ActionIdx, VirtualJobID, 
		LastSubmitTime, LastCompletionTime, ModificationTime, PropID)
		SELECT	@newparentactionid, @actionksname, JobID, @actionidx, @virtualjobid,
		@now, NULL, @mt, @newpropid
		FROM #jobid
	IF (@@ERROR <> 0) 
	BEGIN
		DEALLOCATE action_cursor
		ROLLBACK TRANSACTION CreateActionFromActionList
		COMMIT TRANSACTION CreateActionFromActionList
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromActionList: Failed to insert children action into ActionTmpl; ActionKSName = %s', 18,-1, @actionksname)
		RETURN -1
	END
	
	
	INSERT dbo.ParameterOverrides(entityid,versid,entitytype,actionkp,
				ksname,propname,proptype,objid,status,valuestamp,
				parentjobid,paramindex,ksgname)
	SELECT A.JobID,@versid,dbo.MPex_fnGetEntityType(N'Job'),@actionksname,
				@parentjobks as ksname,B.propname,B.proptype,A.MachineObjID,0,NULL,
				@parentjobid,B.paramindex,NULL
		FROM #jobid as A CROSS JOIN 
		(SELECT ksname,propname,proptype,paramindex FROM ParameterOverrides
			WHERE entityid = @actksid AND versid = @versid AND 
			entitytype = dbo.MPex_fnGetEntityType(N'Ks') AND
			(status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED') = 0))  as B
	IF (@@ERROR <> 0)
	BEGIN
		DEALLOCATE action_cursor
		ROLLBACK TRANSACTION CreateActionFromActionList
		COMMIT TRANSACTION CreateActionFromActionList
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromActionList: Failed to create overrides for child action ks %s', 18,-1, @actionksname)
		RETURN -1
	END	
	INSERT dbo.ActionBaseScript (ActionID, VersID, LangID, ActionScriptXMLPt)
		SELECT	DISTINCT A.ActionID, @versid_action, @langid, @newscriptid
		FROM dbo.ActionTmpl A, #jobid B
		WHERE A.OwnerJobID = B.JobID
		AND A.ActionIdx = @actionidx
		AND A.PropID = @newpropid
	IF (@@ERROR <> 0) 
	BEGIN
		DEALLOCATE action_cursor
		ROLLBACK TRANSACTION CreateActionFromActionList
		COMMIT TRANSACTION CreateActionFromActionList
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromActionList: Failed to insert into dbo.ActionBaseScript the ChildrenActionJob; ActionKSName = %s', 18,-1, @actionksname)
		RETURN -1
	END


	FETCH NEXT FROM action_cursor INTO @actionidx, @actionksname, @actionlocation
END
DEALLOCATE action_cursor
IF EXISTS (SELECT * FROM dbo.tmp_actions)
BEGIN
	UPDATE dbo.Job
		SET Status = Status | 0x01000000
		WHERE ParentJobID = @parentjobid
		AND VersID = @versid
	IF (@@ERROR <> 0) 
	BEGIN
		ROLLBACK TRANSACTION CreateActionFromActionList
		COMMIT TRANSACTION CreateActionFromActionList
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromActionList: Failed to reset the HasAction status for ChildJobs to YES', 18,-1)
		RETURN -1
	END
END
IF EXISTS (SELECT * FROM dbo.ActionTmpl WHERE OwnerJobID = @parentjobid)
BEGIN
	UPDATE dbo.Job
		SET Status = Status | 0x01000000
		WHERE JobID = @parentjobid
	IF (@@ERROR <> 0) 
	BEGIN
		ROLLBACK TRANSACTION CreateActionFromActionList
		COMMIT TRANSACTION CreateActionFromActionList
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromActionList: Failed to update Status of ParentJobID = %d to YES', 18,-1, @parentjobid)
		RETURN -1
	END
END
ELSE
BEGIN
	UPDATE dbo.Job
		SET Status = CASE WHEN Status & 0x01000000 = 0x01000000 THEN Status ^ 0x01000000 ELSE Status END
		WHERE JobID = @parentjobid
	IF (@@ERROR <> 0) 
	BEGIN
		ROLLBACK TRANSACTION CreateActionFromActionList
		COMMIT TRANSACTION CreateActionFromActionList
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromActionList: Failed to update Status of ParentJobID = %d to NOT', 18,-1, @parentjobid)
		RETURN -1
	END
END
COMMIT TRANSACTION CreateActionFromActionList
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


