IF OBJECT_ID ( 'dbo.PropagateKSToAction', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[PropagateKSToAction]
GO


CREATE PROCEDURE [dbo].[PropagateKSToAction]
	@vksid int,	
	@parameter int, 
	@script int,
	@versid int  

WITH ENCRYPTION
AS




CREATE TABLE #actionid (
	ActionID int NOT NULL,
	ParentActionID int NOT NULL,
	OwnerJobID int NOT NULL,
	VersID int NOT NULL,
	ParentJobID int NULL,
	MachineObjID int NULL,
	KSName	varchar(256) NULL,
	PropReservedInteger1 int NULL,
	PropReservedInteger2 int NULL
	)
DECLARE @ksname varchar(256) 
DECLARE @rc int , @ksid int
DECLARE @mt int
DECLARE @stime int, @pidx int
DECLARE @nq_debug int
DECLARE @parentactionid int

exec master..nqp_sp_try 'PropagateKSToAction', @pidx output, @stime output
EXEC master..nq_time @mt output

EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
 RAISERROR('failed dbo.GetGlobalPref 9999.', 18, -1)
 exec master..nqp_sp_error @pidx
 RETURN -1
END

BEGIN TRANSACTION PropagateKSToAction
SAVE TRANSACTION PropagateKSToAction

SELECT @ksname = Name 
	FROM dbo.VirtualKS 
	WHERE VirtualKSID = @vksid
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION PropagateKSToAction
	COMMIT TRANSACTION PropagateKSToAction
	exec master..nqp_sp_error @pidx
	RAISERROR('PropagateKSToAction: Error retrieving the KSName for VKSID = %d and VersID = %d', 18, -1, @vksid, @versid)
	RETURN -1
END

SELECT @ksid = KSID FROM dbo.KS where VirtualKSID = @vksid AND VersID = @versid
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION PropagateKSToAction
	COMMIT TRANSACTION PropagateKSToAction
	exec master..nqp_sp_error @pidx
	RAISERROR('PropagateKSToAction: Error retrieving the KSID for VKSID = %d and VersID = %d', 18, -1, @vksid, @versid)
	RETURN -1
END


IF (EXISTS(SELECT 1 FROM dbo.ActionTmpl A,dbo.ActionParentProperty B WHERE A.ParentActionID = B.ActionID AND A.ActionName = @ksname
	AND B.VersID  = @versid))
BEGIN
INSERT #actionid (ActionID, ParentActionID, OwnerJobID, VersID)
	SELECT DISTINCT A.ActionID, A.ParentActionID, A.OwnerJobID,B.VersID
	FROM dbo.ActionTmpl A , dbo.ActionParentProperty B 
	WHERE A.ParentActionID = B.ActionID
	AND A.ActionName = @ksname
	AND B.VersID  = @versid
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION PropagateKSToAction
	COMMIT TRANSACTION PropagateKSToAction
	exec master..nqp_sp_error @pidx
	RAISERROR('PropagateKSToAction: failed to insert into #actionid for KSName = %s and VersID = %d', 18, -1, @ksname, @versid)
	RETURN -1
END
END
ELSE 
BEGIN
INSERT #actionid (ActionID, ParentActionID, OwnerJobID, VersID)
	SELECT DISTINCT ActionID, ActionID, OwnerJobID,@versid
	FROM dbo.ActionTmpl   
	WHERE ActionName = @ksname
	AND ParentActionID IS NULL

IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION PropagateKSToAction
	COMMIT TRANSACTION PropagateKSToAction
	exec master..nqp_sp_error @pidx
	RAISERROR('PropagateKSToAction: failed to insert into #actionid for KSName = %s and VersID = %d', 18, -1, @ksname, @versid)
	RETURN -1
END
END



UPDATE A
	SET A.PropReservedInteger1 = ISNULL(B.ReservedInteger1, 1),  
		A.PropReservedInteger2 = ISNULL(B.ReservedInteger2, 2)
	FROM #actionid A, dbo.Props B, dbo.ActionTmpl C
	WHERE A.ActionID = C.ActionID
	AND C.PropID = B.PropID
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION PropagateKSToAction
	COMMIT TRANSACTION PropagateKSToAction
	exec master..nqp_sp_error @pidx
	RAISERROR('PropagateKSToAction: failed to update #actionid.PropReservedInteger1 for KSName = %s and VersID = %d', 18, -1, @ksname, @versid)
	RETURN -1
END


UPDATE A
	SET A.MachineObjID = B.MachineObjID , A.ParentJobID = B.ParentJobID,
	A.KSName = B.KSName
	FROM #actionid A,dbo.Job B
	WHERE A.OwnerJobID = B.JobID AND
		B.ParentJobID IS NOT NULL AND A.VersID = B.VersID
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION PropagateKSToAction
	COMMIT TRANSACTION PropagateKSToAction
	exec master..nqp_sp_error @pidx
	RAISERROR('PropagateKSToAction: failed to get machineobjid,parentjobid for the jobs ', 18, -1)
	RETURN -1
END

IF (EXISTS(SELECT 1 from #actionid where ParentJobID IS NULL OR MachineObjID IS NULL OR KSName IS NULL))
BEGIN
	ROLLBACK TRANSACTION PropagateKSToAction
	COMMIT TRANSACTION PropagateKSToAction
	exec master..nqp_sp_error @pidx
	RAISERROR('PropagateKSToAction: machineobjid or parenjobid is null for the jobs ', 18, -1)
	RETURN -1
END


DECLARE @propReservedInteger TABLE (PropReservedInteger1 int NOT NULL, PropReservedInteger2 int NOT NULL)
INSERT @propReservedInteger (PropReservedInteger1, PropReservedInteger2)
	SELECT DISTINCT PropReservedInteger1, PropReservedInteger2
	FROM #actionid
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION PropagateKSToAction
	COMMIT TRANSACTION PropagateKSToAction
	exec master..nqp_sp_error @pidx
	RAISERROR('PropagateKSToAction: failed to insert into @propReservedInteger1 for KSName = %s and VersID = %d', 18, -1, @ksname, @versid)
	RETURN -1
END
IF (@parameter = 1) 
BEGIN	
	
	DECLARE @w_parameterxmlpt int
	DECLARE @parameterxmlpt int
	DECLARE @propid int

	SELECT @w_parameterxmlpt = KSParameterXMLPt 
		FROM dbo.KS 
		WHERE VirtualKSID = @vksid
		AND VersID = @versid
	IF (@@ERROR<>0) OR (@@ROWCOUNT<>1) 
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToAction
		COMMIT TRANSACTION PropagateKSToAction
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToAction: Error retrieving KSParameterXMLPt for VKSID = %d, VersID = %d', 18, -1, @vksid, @versid)
		RETURN -1
	END
	EXEC @rc = dbo.CreateTextPtID @w_parameterxmlpt, @parameterxmlpt OUTPUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToAction
		COMMIT TRANSACTION PropagateKSToAction
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToAction: Error executing CreateTextPtID for Parameter', 18, -1)
		RETURN -1
	END

	DECLARE @propRI1 INT, @propRI2 INT
	DECLARE prop_cursor CURSOR FOR
		SELECT PropReservedInteger1, PropReservedInteger2 FROM @propReservedInteger
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToAction
		COMMIT TRANSACTION PropagateKSToAction
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToAction: Error executing CreateTextPtID for Parameter', 18, -1)
		RETURN -1
	END
	OPEN prop_cursor
	IF (@@ERROR<>0)
	BEGIN
		DEALLOCATE prop_cursor
		ROLLBACK TRANSACTION PropagateKSToAction
		COMMIT TRANSACTION PropagateKSToAction
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToAction: Error executing CreateTextPtID for Parameter', 18, -1)
		RETURN -1
	END
	FETCH NEXT FROM prop_cursor INTO @propRI1, @propRI2
	IF (@@ERROR<>0)
	BEGIN
		DEALLOCATE prop_cursor
		ROLLBACK TRANSACTION PropagateKSToAction
		COMMIT TRANSACTION PropagateKSToAction
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToAction: Error executing CreateTextPtID for Parameter', 18, -1)
		RETURN -1
	END
	WHILE (@@FETCH_STATUS = 0)
	BEGIN
		EXEC @rc = dbo.CreatePropID NULL, @parameterxmlpt, NULL, NULL, NULL, NULL
		IF (@@ERROR<>0 OR @rc = -1 OR @rc IS NULL) 
		BEGIN
			DEALLOCATE prop_cursor
			ROLLBACK TRANSACTION PropagateKSToAction
			COMMIT TRANSACTION PropagateKSToAction
			exec master..nqp_sp_error @pidx
			RAISERROR('PropagateKSToAction: Error executing CreatePropID for Parameter', 18, -1)
			RETURN -1
		END
	
		SET @propid = @rc

		UPDATE dbo.Props
			SET 	ReservedInteger1 = @propRI1,
				ReservedInteger2 = @propRI2
			WHERE PropID = @propid
		IF (@@ERROR<>0)
		BEGIN
			DEALLOCATE prop_cursor
			ROLLBACK TRANSACTION PropagateKSToAction
			COMMIT TRANSACTION PropagateKSToAction
			exec master..nqp_sp_error @pidx
			RAISERROR('PropagateKSToAction: Error updating Props.ReservedInteger1&2 for ActionTmpl', 18, -1)
			RETURN -1
		END
		UPDATE dbo.ActionTmpl
			SET PropID = @propid
			FROM dbo.ActionTmpl A, #actionid B
			WHERE A.ActionID = B.ActionID
			AND B.PropReservedInteger1 = @propRI1
			AND B.PropReservedInteger2 = @propRI2
		IF (@@ERROR<>0)
		BEGIN
			DEALLOCATE prop_cursor
			ROLLBACK TRANSACTION PropagateKSToAction
			COMMIT TRANSACTION PropagateKSToAction
			exec master..nqp_sp_error @pidx
			RAISERROR('PropagateKSToAction: Error updating PropID for ActionTmpl', 18, -1)
			RETURN -1
		END
		UPDATE dbo.ActionParentProperty
			SET PropID = @propid
			FROM dbo.ActionParentProperty A, #actionid B
			WHERE A.ActionID = B.ParentActionID
			AND A.VersID = B.VersID
		IF (@@ERROR<>0)
		BEGIN
			DEALLOCATE prop_cursor
			ROLLBACK TRANSACTION PropagateKSToAction
			COMMIT TRANSACTION PropagateKSToAction
			exec master..nqp_sp_error @pidx
			RAISERROR('PropagateKSToAction: Error updating PropID for ActionParentProperty', 18, -1)
			RETURN -1
		END
		FETCH NEXT FROM prop_cursor INTO @propRI1, @propRI2
		IF (@@ERROR<>0)
		BEGIN
			DEALLOCATE prop_cursor
			ROLLBACK TRANSACTION PropagateKSToAction
			COMMIT TRANSACTION PropagateKSToAction
			exec master..nqp_sp_error @pidx
			RAISERROR('PropagateKSToAction: Error executing CreateTextPtID for Parameter', 18, -1)
			RETURN -1
		END
	END
	DEALLOCATE prop_cursor
	
	
	UPDATE dbo.ParameterOverrides
		SET status = status | 
			dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED')
	WHERE
		entitytype = dbo.MPex_fnGetEntityType(N'Job') AND actionkp = @ksname
		AND versid = @versid AND
		(status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED') = 0)
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToAction
		COMMIT TRANSACTION PropagateKSToAction
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToAction: Error deleting old overrides for child job actions %s', 18, -1,@ksname)
		RETURN -1
	END
	
	
	INSERT ParameterOverrides(entityid,versid,entitytype,actionkp,
				ksname,propname,proptype,objid,status,valuestamp,
				parentjobid,paramindex,ksgname)
	SELECT B.ParentJobID as entityid,@versid,dbo.MPex_fnGetEntityType(N'Job') as entitytype,
			@ksname as 'actionkp',B.KSName, A.propname,A.proptype,NULL,0 as 'status',
			NULL,NULL,A.paramindex,NULL  from
			(SELECT propname,proptype,paramindex FROM ParameterOverrides
				WHERE entityid = @ksid AND entitytype = dbo.MPex_fnGetEntityType(N'KS')
					AND versid = @versid AND
					(status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED') = 0)
					) as A cross join #actionid as B
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToAction
		COMMIT TRANSACTION PropagateKSToAction
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToAction: Error creating new overrides for child job action %s', 18, -1,@ksname)
		RETURN -1
	END
	
	
	INSERT ParameterOverrides(entityid,versid,entitytype,actionkp,
				ksname,propname,proptype,objid,status,valuestamp,
				parentjobid,paramindex,ksgname)
	SELECT B.OwnerJobID as entityid,@versid,dbo.MPex_fnGetEntityType(N'Job') as entitytype,
			@ksname as 'actionkp',B.KSName, A.propname,A.proptype,B.MachineObjID,0 as 'status',
			NULL,B.ParentJobID,A.paramindex,NULL  from
			(SELECT propname,proptype,paramindex FROM ParameterOverrides
				WHERE entityid = @ksid AND entitytype = dbo.MPex_fnGetEntityType(N'KS')
					AND versid = @versid AND
					(status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED') = 0)
					) as A cross join #actionid as B
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToAction
		COMMIT TRANSACTION PropagateKSToAction
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToAction: Error creating new overrides for child job action %s', 18, -1,@ksname)
		RETURN -1
	END
	
END
IF (@script = 1) 
BEGIN  
	DECLARE @w_scriptxmlpt int
	DECLARE @scriptxmlpt int

	SELECT @w_scriptxmlpt = B.KSScriptXMLPt 
		FROM dbo.KS A , dbo.KSScript B 
		WHERE A.VirtualKSID = @vksid
		AND A.VersID = @versid
		AND A.KSID = B.KSID
		AND B.VersID = @versid
	IF (@@ERROR<>0) OR (@@ROWCOUNT<>1) 
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToAction
		COMMIT TRANSACTION PropagateKSToAction
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToAction: Error retrieving KSScriptXMLPt for VKSID = %d, VersID = %d', 18, -1, @vksid, @versid)
		RETURN -1
	END
	EXEC @rc = dbo.CreateTextPtID @w_scriptxmlpt, @scriptxmlpt OUTPUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToAction
		COMMIT TRANSACTION PropagateKSToAction
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToAction: Error executing CreateTextPtID for Script', 18, -1)
		RETURN -1
	END
	UPDATE dbo.ActionBaseScript
		SET ActionScriptXMLPt = @scriptxmlpt
		FROM dbo.ActionBaseScript A, #actionid B
		WHERE A.ActionID = B.ActionID
		AND A.VersID = B.VersID
	IF (@@ERROR<>0) 
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToAction
		COMMIT TRANSACTION PropagateKSToAction
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToAction: Error updating ActionBaseScript for Script, for child actions', 18, -1)
		RETURN -1
	END
	UPDATE dbo.ActionBaseScript
		SET ActionScriptXMLPt = @scriptxmlpt
		FROM dbo.ActionBaseScript A, #actionid B
		WHERE A.ActionID = B.ParentActionID
		AND A.VersID = B.VersID
	IF (@@ERROR<>0) 
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToAction
		COMMIT TRANSACTION PropagateKSToAction
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToAction: Error updating ActionBaseScript for Script, for parent actions', 18, -1)
		RETURN -1
	END
END

UPDATE dbo.Job
	SET Status = CASE WHEN Status & 0x1 = 0x1 THEN (Status & 0xFFFF8000) | 0x11000008 ELSE Status | 0x01000000 END
	FROM dbo.Job A, #actionid B 
	WHERE A.JobID = B.OwnerJobID
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION PropagateKSToAction
	COMMIT TRANSACTION PropagateKSToAction
	exec master..nqp_sp_error @pidx
	RAISERROR('PropagateKSToAction: Error pause peding and restarting OwnerJobs', 18, -1)
	RETURN -1
END

IF (@nq_debug <> 0)
BEGIN
	
	DECLARE parentactionid_cursor CURSOR LOCAL FOR
		SELECT DISTINCT ParentActionID FROM #actionid
	OPEN parentactionid_cursor 
	IF (@@ERROR<>0)
	BEGIN
		DEALLOCATE parentactionid_cursor
		ROLLBACK TRANSACTION PropagateKSToAction
		COMMIT TRANSACTION PropagateKSToAction
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToAction: failed to select KS', 18, -1)
		RETURN -1
	END
	FETCH NEXT FROM PropagateKSToAction INTO @parentactionid
	WHILE (@@FETCH_STATUS = 0)
	BEGIN
		EXEC dbo.verifyParentAction @parentactionid, 'PropagateKSToAction'
		IF (@@trancount = 0) 
		BEGIN
			exec master..nqp_sp_error @pidx
			RETURN -1
		END		
		FETCH NEXT FROM vers_cursor INTO @versid
	END
	DEALLOCATE vers_cursor
END

COMMIT TRANSACTION PropagateKSToAction
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


