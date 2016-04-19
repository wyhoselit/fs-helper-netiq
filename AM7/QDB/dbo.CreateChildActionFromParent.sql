IF OBJECT_ID ( 'dbo.CreateChildActionFromParent', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateChildActionFromParent]
GO


CREATE PROCEDURE [dbo].[CreateChildActionFromParent]
	@childjobid int,
	@parentactionid int,
	@status int 	
			
WITH ENCRYPTION
AS

SET NOCOUNT ON





DECLARE @mt int
DECLARE @rc int
DECLARE @paramxmlpt int, @actionxmlpt int, @scriptxmlpt int, @actionid int, @versid_action int, @langid_action int, @childpropid int
DECLARE @stime int, @pidx int,@actionksname varchar(256),@machineobjid int
DECLARE @nq_debug int

exec master..nqp_sp_try 'CreateChildActionFromParent', @pidx output, @stime output
EXEC master..nq_time @mt out

EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	IF (@nq_debug=1)
		RAISERROR('failed dbo.GetGlobalPref 9999; @rc %d.', 18, -1, @rc)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

IF NOT EXISTS (SELECT JobID FROM dbo.Job WHERE JobID=@childjobid AND Status&0x08000000=0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateChildActionFromParent: invalid childjobid %d',18,-1,@childjobid)
	RETURN -1
END


DECLARE @parentjobid int
SELECT @parentjobid = OwnerJobID , @actionksname = ActionName
	FROM dbo.ActionTmpl
	WHERE ActionID = @parentactionid
IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateChildActionFromParent: Failed: SELECT @parentjobid = OwnerJobID.. for childjobid %d parentactionid %d',
		18,-1,@childjobid, @parentactionid)
	RETURN -1
END

DECLARE @actionlocation int
DECLARE @strict_scheme int
EXEC @rc = GetActionScheme @strict_scheme OUT, @parentjobid
IF (@rc <> 0 OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RETURN -1
END

IF (@strict_scheme = 0) 
BEGIN
	SELECT @versid_action = VersID
		FROM dbo.Job
		WHERE JobID = @childjobid
		AND Status & 0x08000000=0
	IF (@@ERROR <> 0 OR @@ROWCOUNT <> 1)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateChildActionFromParent: select from Job failed',18,-1)
		RETURN -1
	END
END
ELSE 
BEGIN
	SELECT @versid_action = PP.VersID,
		@actionlocation = P.ReservedInteger1
		FROM dbo.ActionParentProperty PP, dbo.Props P
		WHERE PP.ActionID = @parentactionid
		AND PP.PropID = P.PropID
	IF (@@ERROR <> 0 OR @versid_action IS NULL OR @@ROWCOUNT <> 1)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateChildActionFromParent: failed: SELECT @versid_action = P.ReservedInteger2... @parentactionid %d',
			18,-1, @parentactionid)
		RETURN -1
	END

	IF (@status IS NOT NULL AND @actionlocation <> @status)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateChildActionFromParent: Action location %d is different what stored (%d) in @parentactionid %d',
			18,-1, @status, @actionlocation, @parentactionid)
		RETURN -1
	END
END







SELECT @childpropid = PropID FROM dbo.ActionParentProperty WHERE ActionID = @parentactionid 
	AND VersID = @versid_action 
IF (@@ROWCOUNT<>1 OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateChildActionFromParent: invalid actionid %d in ActionParentProperty',18,-1,@parentactionid)
	RETURN -1
END
SELECT @scriptxmlpt = ActionScriptXMLPt, @langid_action = LangID FROM dbo.ActionBaseScript WHERE ActionID = @parentactionid AND VersID =@versid_action 
IF (@@ROWCOUNT<>1 OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateChildActionFromParent: invalid actionid %d in ActionBaseScript',18,-1,@parentactionid)
	RETURN -1
END

DECLARE @myerror int
DECLARE @myrowcount int

BEGIN TRANSACTION CreateChildActionFromParent
SAVE TRANSACTION CreateChildActionFromParent

INSERT dbo.ActionTmpl (ParentActionID, ActionName, OwnerJobID, ActionIdx, VirtualJobID, 
	ChildInvokeCount, BiasedTime, PropID,
	LastSubmitTime, LastCompletionTime, ModificationTime)
	SELECT ActionID, ActionName, @childjobid, ActionIdx, VirtualJobID, 
	0, BiasedTime, @childpropid,
	LastSubmitTime, LastCompletionTime, @mt
	FROM dbo.ActionTmpl 
	WHERE ActionID = @parentactionid
SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
IF (@myerror<>0 OR @myrowcount <> 1)
BEGIN
	ROLLBACK TRANSACTION CreateChildActionFromParent
	COMMIT TRANSACTION CreateChildActionFromParent
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateChildActionFromParent: failed to insert ActionTmpl @@ERROR=%d @@ROWCOUNT=%d, parentactionid=%d, childjobid=%d',
		18,-1,@myerror, @myrowcount, @parentactionid,@childjobid)
	RETURN -1
END

SELECT @actionid = @@IDENTITY
 


IF (EXISTS(SELECT 1 FROM dbo.ParameterOverrides WHERE entityid = @parentjobid AND
			entitytype = dbo.MPex_fnGetEntityType(N'Job') AND
			actionkp = @actionksname AND  versid = @versid_action AND 
			((status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED')) = 0)))
BEGIN
	SELECT @machineobjid = MachineObjID  from dbo.Job where JobID = @childjobid
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION CreateChildActionFromParent
		COMMIT TRANSACTION CreateChildActionFromParent
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateChildActionFromParent: failed to get machineobjid childjobid=%d',
			18,-1,@childjobid)
		RETURN -1
	
	END
	INSERT dbo.ParameterOverrides (entityid,versid,entitytype,actionkp,
				ksname,propname,proptype,objid,status,valuestamp,
				parentjobid,paramindex,ksgname)
			SELECT @childjobid as 'entityid',@versid_action,entitytype,@actionksname,
				ksname,propname,proptype,@machineobjid as 'objid',
				status,null as 'valuestamp',@parentjobid as 'parentjobid',
				paramindex,ksgname
			FROM dbo.ParameterOverrides 
			WHERE entityid = @parentjobid AND versid = @versid_action AND
				entitytype = dbo.MPex_fnGetEntityType(N'Job')
				AND actionkp = @actionksname
				AND (status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED') = 0)
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION CreateChildActionFromParent
		COMMIT TRANSACTION CreateChildActionFromParent
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateChildActionFromParent: failed to create override parentactionid=%d, childjobid=%d',
			18,-1, @parentactionid,@childjobid)
		RETURN -1
	END
END


INSERT	dbo.ActionBaseScript (ActionID, VersID, LangID, ActionScriptXMLPt)
	VALUES (@actionid, @versid_action, @langid_action, @scriptxmlpt)
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION CreateChildActionFromParent
	COMMIT TRANSACTION CreateChildActionFromParent
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateChildActionFromParent: failed to insert ActionBaseScript, parentactionid=%d, childjobid=%d',18,-1,@parentactionid,@childjobid)
	RETURN -1
END

UPDATE dbo.Job
	SET Status = Status | 0x01000000, ModificationTime = @mt
	WHERE JobID = @childjobid
IF (@@ERROR <>0)
BEGIN
	ROLLBACK TRANSACTION CreateChildActionFromParent
	COMMIT TRANSACTION CreateChildActionFromParent
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateChildActionFromParent: failed to set Job.Status, childjobid %d', 18, -1, @childjobid)
	RETURN -1
END



COMMIT TRANSACTION CreateChildActionFromParent
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


