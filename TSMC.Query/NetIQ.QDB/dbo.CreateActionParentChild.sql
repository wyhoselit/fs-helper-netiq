IF OBJECT_ID ( 'dbo.CreateActionParentChild', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateActionParentChild]
GO


CREATE PROCEDURE [dbo].[CreateActionParentChild]
	@parentactionid int output,
	@actionksname varchar(256),
	@actionidx int,
	@parentjobid int,
	@virtualjobid int, 
	@biasedtime int, 
	@status int,
	@actionxml text,
	@versid_childjob int,	 
		
		
	@paramxml text
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @rc int, @mt int, @adminuser int, @aidx int
DECLARE @versid_action int, @langid_action int, @actionxmlpt int, @scriptxmlpt int
DECLARE @childjobid int, @parentpropid int,@ksStatus int
DECLARE @stime int, @pidx int
DECLARE @paramxmlpt int,@childmachineobjid int
DECLARE @nq_debug int

exec master..nqp_sp_try 'CreateActionParentChild', @pidx output, @stime output
EXEC master..nq_time @mt out

EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	IF (@nq_debug=1)
		RAISERROR('failed dbo.GetGlobalPref 9999; @rc %d.', 18, -1, @rc)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

BEGIN TRANSACTION CreateActionParentChild
SAVE TRANSACTION CreateActionParentChild


DECLARE @err int, @rowcount int

SELECT @parentactionid = ActionID
	FROM dbo.ActionTmpl A, dbo.Props P
	WHERE A.OwnerJobID = @parentjobid 
	AND A.ActionIdx = @actionidx
	AND A.PropID = P.PropID
	AND P.ReservedInteger2 = @versid_childjob
		
SELECT @err = @@ERROR, @rowcount = @@ROWCOUNT
IF (@err<>0)
BEGIN
	ROLLBACK TRANSACTION CreateActionParentChild
	COMMIT TRANSACTION CreateActionParentChild
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionParentChild: select failed for ActionTmpl',18,-1)
	RETURN -1
END
IF (@rowcount = 0)
BEGIN
	INSERT dbo.ActionTmpl (ParentActionID, ActionName, OwnerJobID, ActionIdx, VirtualJobID, 
		ChildInvokeCount, BiasedTime, PropID,
		LastSubmitTime, LastCompletionTime, ModificationTime)
		VALUES (NULL, @actionksname, @parentjobid, @actionidx, @virtualjobid, 
		0, @biasedtime, NULL,
		NULL, NULL, @mt)
	
	
	IF (@@ERROR <>0)
	BEGIN
		ROLLBACK TRANSACTION CreateActionParentChild
		COMMIT TRANSACTION CreateActionParentChild
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionParentChild: failed to insert parent action into ActionTmpl', 18, -1)
		RETURN -1
	END
	SELECT @parentactionid = @@IDENTITY
END
ELSE 
BEGIN
	ROLLBACK TRANSACTION CreateActionParentChild
	COMMIT TRANSACTION CreateActionParentChild
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionParentChild: unexpected existence of  @parentactionid = %d, @parentjobid %d, @versid_childjob %d, @actionksname %s, @actionidx %d',
		18,-1, @parentactionid, @parentjobid, @versid_childjob, @actionksname, @actionidx)
	RETURN -1
END

IF (   (@versid_childjob & 0x1 = 0x1 AND @versid_childjob & 0x2 = 0x2)
    OR (@versid_childjob & 0x1 = 0x1 AND @versid_childjob & 0x4 = 0x4)
    OR (@versid_childjob & 0x2 = 0x2 AND @versid_childjob & 0x4 = 0x4))
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionParentChild: @versid_childjob cannot be bit combination %d',
		18,-1,@versid_childjob)
	RETURN -1
END


SELECT @ksStatus = Status
	FROM dbo.VirtualKS (NOLOCK)
	WHERE Name = @actionksname
IF (@@ROWCOUNT = 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionParentChild: invalid Action name %s',18,-1,@actionksname)
	RETURN -1
END
EXEC @adminuser = dbo.ifadmin
IF (@adminuser=0 AND @ksStatus&1=1)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionParentChild: non-admin user cannot create admin-only action %s',18,-1,@actionksname)
	RETURN -1
END

IF NOT EXISTS (SELECT JobID FROM dbo.Job (NOLOCK) WHERE JobID=@parentjobid AND Status & 0x08000000=0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionParentChild: invalid jobid %d',18,-1,@parentjobid)
	RETURN -1
END


SELECT  1 from dbo.ActionTmpl A, dbo.Props P
	WHERE A.ActionName = @actionksname 
	AND A.OwnerJobID = @parentjobid
	AND A.PropID = P.PropID
	AND P.ReservedInteger2 = @versid_childjob

IF (@@ROWCOUNT <> 0) OR @@ERROR <> 0 
	
BEGIN
	ROLLBACK TRANSACTION CreateActionParentChild
	COMMIT TRANSACTION CreateActionParentChild 
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionParentChild: duplicate action KS %s',18,-1,@actionksname)
	RETURN -1
END




IF (@status & 0x1 = 0x1)	
BEGIN

	SET @versid_action = dbo.GetNTMSVersID()
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION CreateActionParentChild
		COMMIT TRANSACTION CreateActionParentChild
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionParentChild: failed to get the NT MSs VersID for MS Action', 18, -1)
		RETURN -1
	END
END
ELSE 
BEGIN
	SET @versid_action = @versid_childjob
END
SELECT @langid_action = MAX(LangID) FROM dbo.KSScript WHERE Name = @actionksname AND VersID =@versid_action
IF (@@ERROR <>0)
BEGIN
	ROLLBACK TRANSACTION CreateActionParentChild
	COMMIT TRANSACTION CreateActionParentChild
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionParentChild: failed to get max KSScript LangID for @actionksname %s', 18, -1, @actionksname)
	RETURN -1
END

SELECT @scriptxmlpt = KSScriptXMLPt
	FROM dbo.KSScript
	WHERE Name = @actionksname
	AND VersID = @versid_action
	AND LangID = @langid_action
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION CreateActionParentChild
	COMMIT TRANSACTION CreateActionParentChild
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionParentChild: select failed for KSScript',18,-1)
	RETURN -1
END
EXEC @rc = dbo.CopyTextPt @scriptxmlpt, @scriptxmlpt OUT
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION CreateActionParentChild
	COMMIT TRANSACTION CreateActionParentChild
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionParentChild: CopyTextPt failed for @scriptxmlpt, actionksname %s, parentjobid %d, virtualjobid %d',18,-1,@actionksname,@parentjobid,@virtualjobid)
	RETURN -1
END
IF ((@virtualjobid IS NULL) OR (@virtualjobid =0))	
BEGIN
	EXEC @rc = dbo.CreateTextPt @paramxml, @paramxmlpt OUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION CreateActionParentChild
		COMMIT TRANSACTION CreateActionParentChild
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionParentChild: CreateTextPt failed for @paramxml1, actionksname %s, parentjobid %d, virtualjobid %d',18,-1,@actionksname,@parentjobid,@virtualjobid)
		RETURN -1
	END
END
ELSE  
BEGIN
	SELECT @paramxmlpt = KSParameterXMLPt, @actionxmlpt = KSActionXMLPt FROM dbo.KS WHERE Name = @actionksname and VersID = @versid_action
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION CreateActionParentChild
		COMMIT TRANSACTION CreateActionParentChild
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionParentChild: select failed for KS',18,-1)
		RETURN -1
	END
	EXEC @rc = dbo.CopyTextPt @paramxmlpt, @paramxmlpt OUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION CreateActionParentChild
		COMMIT TRANSACTION CreateActionParentChild
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionParentChild: CopyTextPt failed for @paramxmlpt, actionksname %s, parentjobid %d, virtualjobid %d',18,-1,@actionksname,@parentjobid,@virtualjobid)
		RETURN -1
	END
END

EXEC @parentpropid = dbo.CreatePropID NULL, @paramxmlpt, NULL, NULL, NULL, NULL
IF (@@ERROR<>0 OR @parentpropid = -1 OR @parentpropid IS NULL) 
BEGIN
	ROLLBACK TRANSACTION CreateActionParentChild
	COMMIT TRANSACTION CreateActionParentChild
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionParentChild: CreatePropID failed for @paramxmlpt', 18, -1)
	RETURN -1
END

UPDATE dbo.Props
	SET ReservedInteger1 = @status,
	    ReservedInteger2 = @versid_childjob
	WHERE PropID = @parentpropid
IF (@@ERROR <>0)
BEGIN
	ROLLBACK TRANSACTION CreateActionParentChild
	COMMIT TRANSACTION CreateActionParentChild
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionParentChild: failed to UPDATE Props @parentactionid = %d, @versid_childjob = %d, @parentpropid = %d',
		18, -1, @parentactionid, @versid_childjob, @parentpropid)
	RETURN -1
END



Declare @masterstatus  int
SELECT @masterstatus = Status & 0x00004000 From dbo.Job Where JobID = @parentjobid
IF @masterstatus =0
BEGIN
INSERT dbo.ActionParentProperty (ActionID, VersID, PropID) 
	VALUES (@parentactionid, @versid_action, @parentpropid)
	
IF (@@ERROR <>0)
BEGIN
	ROLLBACK TRANSACTION CreateActionParentChild
	COMMIT TRANSACTION CreateActionParentChild
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionParentChild: failed to insert into ActionParentProperty @parentactionid = %d, @versid_action = %d, @parentpropid = %d',
		18, -1, @parentactionid, @versid_action, @parentpropid)
	RETURN -1
END
END 
ELSE
	Update dbo.ActionTmpl Set PropID = @parentpropid Where ActionID = @parentactionid

INSERT dbo.ActionBaseScript (ActionID, VersID, LangID, ActionScriptXMLPt)
	VALUES (@parentactionid, @versid_action, @langid_action, @scriptxmlpt)
IF (@@ERROR <>0)
BEGIN
	ROLLBACK TRANSACTION CreateActionParentChild
	COMMIT TRANSACTION CreateActionParentChild
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionParentChild: failed to insert parent action into ActionBaseScript', 18, -1)
	RETURN -1
END


UPDATE dbo.Job
	SET Status = Status | 0x01000000, ModificationTime = @mt
	WHERE JobID = @parentjobid		
IF (@@ERROR <>0)
BEGIN
	ROLLBACK TRANSACTION CreateActionParentChild
	COMMIT TRANSACTION CreateActionParentChild
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionParentChild: failed to set Job.Status, parentjobid %d', 18, -1, @parentjobid)
	RETURN -1
END





IF @masterstatus =0
DECLARE childaction_cursor CURSOR FOR
	SELECT JobID FROM dbo.Job WHERE ParentJobID = @parentjobid AND Status & 0x08000000=0 AND VersID = @versid_childjob
ELSE	
	DECLARE childaction_cursor CURSOR FOR
	SELECT JobID FROM dbo.Job WHERE MasterJobID = @parentjobid AND Status & 0x08000000=0 AND VersID = @versid_childjob 

OPEN childaction_cursor
IF (@@ERROR<>0)
BEGIN
	DEALLOCATE childaction_cursor
	ROLLBACK TRANSACTION CreateActionParentChild
	COMMIT TRANSACTION CreateActionParentChild
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionParentChild: select failed for Job cursor',18,-1)
	RETURN -1
END
FETCH NEXT FROM childaction_cursor INTO @childjobid
WHILE (@@FETCH_STATUS = 0)
BEGIN
	IF @masterstatus =0	
	BEGIN
		EXEC @rc = dbo.CreateChildActionFromParent @childjobid, @parentactionid, @status 
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			DEALLOCATE childaction_cursor
			ROLLBACK TRANSACTION CreateActionParentChild
			COMMIT TRANSACTION CreateActionParentChild
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateActionParentChild: failed to execute CreateChildActionFromParent', 18, -1)
			RETURN -1
		END
	END
	ELSE
	Begin 
		EXEC @rc = dbo.CreateActionChild @actionksname, @actionidx, @childjobid ,@virtualjobid, @biasedtime, @status, @paramxml
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			DEALLOCATE childaction_cursor
			ROLLBACK TRANSACTION CreateActionParentChild
			COMMIT TRANSACTION CreateActionParentChild
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateActionParentChild: failed to execute CreateChildActionFromParent', 18, -1)
			RETURN -1
		END
		 
		
		
		IF (EXISTS(SELECT 1 FROM dbo.ParameterOverrides WHERE entityid = @parentjobid AND
			entitytype = dbo.MPex_fnGetEntityType(N'Job') AND
			actionkp = @actionksname AND  versid = @versid_action AND 
			((status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED')) = 0)))
		BEGIN
			
			SELECT @childmachineobjid = MachineObjID from dbo.Job where JobID = @childjobid
			IF (@@ERROR <> 0)
			BEGIN 
				DEALLOCATE childaction_cursor
				ROLLBACK TRANSACTION CreateActionParentChild
				COMMIT TRANSACTION CreateActionParentChild
				exec master..nqp_sp_error @pidx
				RAISERROR('CreateActionParentChild: failed to get child job machine obj id ', 18, -1)
				RETURN -1
			END
			
			INSERT dbo.ParameterOverrides (entityid,versid,entitytype,actionkp,
				ksname,propname,proptype,objid,status,valuestamp,
				parentjobid,paramindex,ksgname)
			SELECT @childjobid as 'entityid',@versid_action,entitytype,@actionksname,
				ksname,propname,proptype,@childmachineobjid as 'objid',
				status,null as 'valuestamp',@parentjobid as 'parentjobid',
				paramindex,ksgname
			FROM dbo.ParameterOverrides 
			WHERE entityid = @parentjobid AND versid = @versid_action AND
				entitytype = dbo.MPex_fnGetEntityType(N'Job')
				AND actionkp = @actionksname
				AND (status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED') = 0)
			IF (@@ERROR <> 0)
			BEGIN 
				DEALLOCATE childaction_cursor
				ROLLBACK TRANSACTION CreateActionParentChild
				COMMIT TRANSACTION CreateActionParentChild
				exec master..nqp_sp_error @pidx
				RAISERROR('CreateActionParentChild: failed to copy overrides from parent', 18, -1)
				RETURN -1
			END
		END
	End
	FETCH	NEXT FROM childaction_cursor INTO @childjobid
END
DEALLOCATE childaction_cursor

IF (@nq_debug = 1)
BEGIN
	EXEC @rc = dbo.verifyParentAction @parentactionid, 'CreateActionParentChild'
	IF (@@trancount = 0) 
	BEGIN
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
END

COMMIT TRANSACTION CreateActionParentChild
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


