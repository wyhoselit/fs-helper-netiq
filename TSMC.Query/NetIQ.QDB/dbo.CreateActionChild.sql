IF OBJECT_ID ( 'dbo.CreateActionChild', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateActionChild]
GO


CREATE PROCEDURE [dbo].[CreateActionChild]
	@actionksname varchar(256),
	@actionidx int,
	@ownerjobid int,
	@virtualjobid int,
	@biasedtime int, 
	@status int,	
	@paramxml text

WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @rc int, @mt int, @adminuser int
DECLARE @langid_action int, @paramxmlpt int, @scriptxmlpt int
DECLARE @actionid int, @propid int, @versid_action int, @versid_job int
DECLARE @parentjobid int, @masterstatus int
DECLARE @stime int, @pidx int
DECLARE @nq_debug int
DECLARE @versid_childjob int

exec master..nqp_sp_try 'CreateActionChild', @pidx output, @stime output
EXEC master..nq_time @mt out

EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	IF (@nq_debug=1)
		RAISERROR('failed dbo.GetGlobalPref 9999; @rc %d.', 18, -1, @rc)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

SELECT @parentjobid = ParentJobID, @versid_childjob = VersID, @masterstatus = Status & 0x00004000 FROM dbo.Job 
	WHERE JobID=@ownerjobid AND Status & 0x08000000=0 AND ParentJobID IS NOT NULL
IF (@@ERROR <> 0 OR @@ROWCOUNT <> 1)
BEGIN
	RAISERROR('CreateActionChild: invalid ownerjobid %d',18,-1,@ownerjobid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

SELECT 	@versid_job = VersID FROM dbo.Job (NOLOCK) WHERE JobID = @ownerjobid
IF (@@ROWCOUNT = 0 OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionChild: failed to get version for jobid %d',18,-1,@ownerjobid)
	RETURN -1
END



IF @masterstatus <>0
BEGIN
	Declare @parentactionid int

	EXEC @rc = dbo.CreateActionParentChild @parentactionid, @actionksname, @actionidx, @ownerjobid, @virtualjobid, @biasedtime, @status, NULL, @versid_job, @paramxml
	IF (@rc <>0 OR (@parentactionid IS NULL) OR @parentactionid = 0)
	Begin
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionChild: failed to create action for master job, ownerjobid %d',18,-1,@ownerjobid)
		RETURN @rc
	End
	ELSE
	Begin
		exec master..nqp_sp_done @pidx
		Return 0
	End

END

BEGIN TRANSACTION CreateActionChild
SAVE TRANSACTION CreateActionChild

IF (@status & 0x1 = 0x1)	
BEGIN
	
	EXEC @rc = dbo.GetMSActionVersid @ownerjobid, @versid_action OUTPUT
	IF (@@ERROR<>0 OR @rc <> 0)
	BEGIN
		ROLLBACK TRANSACTION CreateActionChild
		COMMIT TRANSACTION CreateActionChild
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionChild: dbo.GetMSActionVersid failed for @ownerjobid %d',
			18,-1, @ownerjobid)
		RETURN -1
	END
	SELECT @langid_action = MAX(LangID) FROM dbo.KSScript WHERE Name = @actionksname AND VersID =@versid_action
	IF (@@ERROR <>0)
	BEGIN
		ROLLBACK TRANSACTION CreateActionChild
		COMMIT TRANSACTION CreateActionChild
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionChild: failed max LangID for ownerjobid %d', 18, -1, @ownerjobid)
		RETURN -1
	END
END
ELSE 
BEGIN
	SET @versid_action = @versid_job
	SELECT	@langid_action = MAX(LangID) FROM dbo.KSScript WHERE Name = @actionksname AND VersID =@versid_action
	IF (@@ERROR <>0)
	BEGIN
		ROLLBACK TRANSACTION CreateActionChild
		COMMIT TRANSACTION CreateActionChild
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionChild: failed max LangID (2) for ownerjobid %d', 18, -1, @ownerjobid)
		RETURN -1
	END
END

SELECT	@scriptxmlpt = KSScriptXMLPt FROM dbo.KSScript WHERE Name = @actionksname AND VersID = @versid_action AND LangID = @langid_action
IF (@@ROWCOUNT <> 1 OR @@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CreateActionChild
	COMMIT TRANSACTION CreateActionChild
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionChild: invalid actionksname %s, versid %d, langid %d',
		18,-1,@actionksname,@versid_action,@langid_action)
	RETURN -1
END

EXEC @rc = dbo.CopyTextPt @scriptxmlpt, @scriptxmlpt OUT
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION CreateActionChild
	COMMIT TRANSACTION CreateActionChild
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionChild: CopyTextPt failed for @scriptxmlpt, ownerjobid %d',18,-1,@ownerjobid)
	RETURN -1
END

EXEC @rc = dbo.CreateTextPt @paramxml, @paramxmlpt OUT
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION CreateActionChild
	COMMIT TRANSACTION CreateActionChild
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionChild: CreateTextPt failed for @paramxml, ownerjobid %d',18,-1,@ownerjobid)
	RETURN -1
END

EXEC @propid = dbo.CreatePropID NULL, @paramxmlpt, NULL, NULL, NULL, NULL
IF (@@ERROR<>0 OR @propid = -1 OR @propid IS NULL) 
BEGIN 
	ROLLBACK TRANSACTION CreateActionChild
	COMMIT TRANSACTION CreateActionChild
	EXEC master..nqp_sp_error @pidx
 	RAISERROR('CreateActionChild: failed to create PropID, ownerjobid %d', 18, -1, @ownerjobid)
	RETURN -1
END

UPDATE dbo.Props
	SET ReservedInteger1 = @status, 
	    ReservedInteger2 = @versid_childjob
	WHERE PropID = @propid
IF (@@ERROR <>0)
BEGIN
	ROLLBACK TRANSACTION CreateActionChild
	COMMIT TRANSACTION CreateActionChild
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionChild: failed to UPDATE Props id = %d, @versid_childjob = %d, @status = %d for child job %d.',
		18, -1, @propid, @versid_childjob, @status, @ownerjobid)
	RETURN -1
END


INSERT 	dbo.ActionTmpl (ParentActionID, ActionName, OwnerJobID, ActionIdx, VirtualJobID, 
	ChildInvokeCount, BiasedTime, PropID,
	LastSubmitTime, LastCompletionTime, ModificationTime)
	VALUES (NULL, @actionksname, @ownerjobid, @actionidx, @virtualjobid, 
	0, @biasedtime, @propid,
	NULL, NULL, @mt)
IF (@@ERROR <>0)
BEGIN
	ROLLBACK TRANSACTION CreateActionChild
	COMMIT TRANSACTION CreateActionChild
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionChild: failed to insert child action into ActionTmpl, ownerjobid %d', 18, -1, @ownerjobid)
	RETURN -1
END
SELECT @actionid = @@IDENTITY

INSERT	dbo.ActionBaseScript (ActionID, VersID, LangID, ActionScriptXMLPt)
	VALUES (@actionid, @versid_action, @langid_action, @scriptxmlpt)
IF (@@ERROR <>0)
BEGIN
	ROLLBACK TRANSACTION CreateActionChild
	COMMIT TRANSACTION CreateActionChild
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionChild: failed to insert child action into ActionBaseScript, ownerjobid %d', 18, -1, @ownerjobid)
	RETURN -1
END


UPDATE dbo.Job
	SET Status = Status | 0x01000000, ModificationTime = @mt
	WHERE JobID = @ownerjobid	
IF (@@ERROR <>0)
BEGIN
	ROLLBACK TRANSACTION CreateActionChild
	COMMIT TRANSACTION CreateActionChild
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionChild: failed to set Job.Status, ownerjobid %d', 18, -1, @ownerjobid)
	RETURN -1
END

IF (@nq_debug = 1)
BEGIN
	EXEC @rc = dbo.verifyChildAction @actionid, 'CreateActionChild'
	IF (@@trancount = 0) 
	BEGIN
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
END

COMMIT TRANSACTION CreateActionChild
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


