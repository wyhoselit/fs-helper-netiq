IF OBJECT_ID ( 'dbo.CreateActionFromJobBag', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateActionFromJobBag]
GO




CREATE PROCEDURE [dbo].[CreateActionFromJobBag]
	@parentactionid int output,
	@actionksname varchar(256),
	@actionidx int,
	@parentjobid int,
	@virtualjobid int,
	@biasedtime int, 
	@status int

WITH ENCRYPTION
AS
SET NOCOUNT ON



IF (@status IS NULL)
BEGIN
	RAISERROR('CreateActionFromJobBag: @status cannot be NULL for Action %s @parentjobid %d',
		18,-1,@actionksname, @parentjobid)
	RETURN -1
END

DECLARE @rc int, @mt int, @adminuser int
DECLARE @versid int, @langid int, @paramxmlpt int, @actionxmlpt int, @scriptxmlpt int
DECLARE	@childjobid int, @countvers int, @parentpropid int, @ksStatus int
DECLARE @stime int, @pidx int
DECLARE @nq_debug int


SELECT @ksStatus = Status
	FROM dbo.VirtualKS (NOLOCK)
	WHERE Name = @actionksname

IF (@@ROWCOUNT = 0)
BEGIN
	RAISERROR('CreateActionFromJobBag: invalid Action name %s',18,-1,@actionksname)
	RETURN -1
END

exec master..nqp_sp_try 'CreateActionFromJobBag', @pidx output, @stime output

EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	IF (@nq_debug=1)
		RAISERROR('failed dbo.GetGlobalPref 9999; @rc %d.', 18, -1, @rc)
	exec master..nqp_sp_error @pidx
	RETURN -1
END


EXEC master..nq_time @mt out
EXEC @adminuser = dbo.ifadmin

IF (@adminuser=0 AND @ksStatus&1=1)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionFromJobBag: non-admin user cannot create admin-only action %s',18,-1,@actionksname)
	RETURN -1
END

IF NOT EXISTS (SELECT JobID FROM dbo.Job (NOLOCK) WHERE JobID=@parentjobid AND Status&0x08000000=0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionFromJobBag: invalid jobid %d',18,-1,@parentjobid)
	RETURN -1
END

BEGIN TRANSACTION CreateActionFromJobBag
SAVE TRANSACTION CreateActionFromJobBag



IF (@status & 0x1 = 0x1) 
BEGIN
	
	SELECT @versid = VersID
		FROM dbo.MCVersLang
		WHERE MCMachineObjID =
		(SELECT MAX(ObjID) FROM dbo.Object WHERE TypeID IN (SELECT TypeID From fnListAllMachineType(0)) 
			
			 AND Status&0x08000002=2)
	IF (@@ROWCOUNT = 0 OR @@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION CreateActionFromJobBag
		COMMIT TRANSACTION CreateActionFromJobBag
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromJobBag: failed to select MC version on MS machine, Please make sure MS is running, actionksname %s, parentjobid %d, virtualjobid %d',18,-1,@actionksname,@parentjobid,@virtualjobid)
		RETURN -1
	END
	SELECT 	@langid = MAX(LangID) FROM dbo.KSScript WHERE Name = @actionksname AND VersID =@versid
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION CreateActionFromJobBag
		COMMIT TRANSACTION CreateActionFromJobBag
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromJobBag: failed to select KSScript',18,-1)
		RETURN -1
	END
	SELECT @paramxmlpt = KSParameterXMLPt, @actionxmlpt = KSActionXMLPt FROM dbo.KS WHERE Name = @actionksname and VersID = @versid
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION CreateActionFromJobBag
		COMMIT TRANSACTION CreateActionFromJobBag
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromJobBag: failed to select KS',18,-1)
		RETURN -1
	END
	EXEC @rc = dbo.CopyTextPt @paramxmlpt, @paramxmlpt OUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION CreateActionFromJobBag
		COMMIT TRANSACTION CreateActionFromJobBag
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromJobBag: CopyTextPt failed, actionksname %s, parentjobid %d, virtualjobid %d',18,-1,@actionksname,@parentjobid,@virtualjobid)
		RETURN -1
	END

	SELECT	@scriptxmlpt = KSScriptXMLPt FROM dbo.KSScript WHERE Name = @actionksname AND VersID = @versid AND LangID = @langid
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION CreateActionFromJobBag
		COMMIT TRANSACTION CreateActionFromJobBag
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromJobBag: failed to select KSScript',18,-1)
		RETURN -1
	END
	EXEC @rc = dbo.CopyTextPt @scriptxmlpt, @scriptxmlpt OUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION CreateActionFromJobBag
		COMMIT TRANSACTION CreateActionFromJobBag
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromJobBag: CopyTextPt failed, actionksname %s, parentjobid %d, virtualjobid %d',18,-1,@actionksname,@parentjobid,@virtualjobid)
		RETURN -1
	END
	INSERT 	dbo.ActionTmpl (ParentActionID, ActionName, OwnerJobID, ActionIdx, VirtualJobID, 
		ChildInvokeCount, BiasedTime, PropID,
		LastSubmitTime, LastCompletionTime, ModificationTime)
		VALUES (NULL, @actionksname, @parentjobid, @actionidx, @virtualjobid, 
		0, @biasedtime, NULL, 
		NULL, NULL, @mt)
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION CreateActionFromJobBag
		COMMIT TRANSACTION CreateActionFromJobBag
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromJobBag: failed to insert ActionTmpl, actionksname %s, parentjobid %d, virtualjobid %d',18,-1,@actionksname,@parentjobid,@virtualjobid)
		RETURN -1
	END
	SELECT 	@parentactionid = @@IDENTITY

	EXEC @parentpropid = dbo.CreatePropID NULL, @paramxmlpt, NULL, NULL, NULL, NULL
	IF (@@ERROR<>0 OR @parentpropid = -1 OR @parentpropid IS NULL) 
	BEGIN
		ROLLBACK TRANSACTION CreateActionFromJobBag
		COMMIT TRANSACTION CreateActionFromJobBag
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromJobBag: failed to CreatePropID for @paramxmlpt, actionksname %s, parentjobid %d, virtualjobid %d',18,-1,@actionksname,@parentjobid,@virtualjobid)
		RETURN -1
	END
	INSERT 	dbo.ActionParentProperty (ActionID, VersID, PropID) 
		VALUES	(@parentactionid, @versid, @parentpropid)
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION CreateActionFromJobBag
		COMMIT TRANSACTION CreateActionFromJobBag
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromJobBag: failed to insert ActionParentProperty, actionksname %s, parentjobid %d, virtualjobid %d',18,-1,@actionksname,@parentjobid,@virtualjobid)
		RETURN -1
	END
	INSERT	dbo.ActionBaseScript (ActionID, VersID, LangID, ActionScriptXMLPt)
		VALUES (@parentactionid, @versid, @langid, @scriptxmlpt)
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION CreateActionFromJobBag
		COMMIT TRANSACTION CreateActionFromJobBag
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromJobBag: failed to insert ActionBaseScript, actionksname %s, parentjobid %d, virtualjobid %d',18,-1,@actionksname,@parentjobid,@virtualjobid)
		RETURN -1
	END
END
ELSE  
BEGIN
	SELECT @parentactionid = 0
	SELECT @countvers = COUNT(*) FROM dbo.KS WHERE Name = @actionksname
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION CreateActionFromJobBag
		COMMIT TRANSACTION CreateActionFromJobBag
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromJobBag: failed to select KS',18,-1)
		RETURN -1
	END
	WHILE (@countvers >0)
	BEGIN
		SET ROWCOUNT @countvers
		SELECT 	@versid = VersID FROM dbo.KS WHERE Name = @actionksname
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION CreateActionFromJobBag
			COMMIT TRANSACTION CreateActionFromJobBag
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateActionFromJobBag: failed to select KS',18,-1)
			RETURN -1
		END
		SET ROWCOUNT 0
		SELECT 	@langid = MAX(LangID) FROM dbo.KSScript WHERE Name = @actionksname AND VersID =@versid
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION CreateActionFromJobBag
			COMMIT TRANSACTION CreateActionFromJobBag
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateActionFromJobBag: failed to select KSScript',18,-1)
			RETURN -1
		END


		SELECT @paramxmlpt = KSParameterXMLPt, @actionxmlpt = KSActionXMLPt FROM dbo.KS WHERE Name = @actionksname and VersID = @versid
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION CreateActionFromJobBag
			COMMIT TRANSACTION CreateActionFromJobBag
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateActionFromJobBag: failed to select KS',18,-1)
			RETURN -1
		END

		EXEC @rc = dbo.CopyTextPt @paramxmlpt, @paramxmlpt OUT
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			ROLLBACK TRANSACTION CreateActionFromJobBag
			COMMIT TRANSACTION CreateActionFromJobBag
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateActionFromJobBag: CopyTextPt failed, actionksname %s, parentjobid %d, virtualjobid %d',18,-1,@actionksname,@parentjobid,@virtualjobid)
			RETURN -1
		END

		EXEC @rc = dbo.CopyTextPt @actionxmlpt, @actionxmlpt OUT
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			ROLLBACK TRANSACTION CreateActionFromJobBag
			COMMIT TRANSACTION CreateActionFromJobBag
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateActionFromJobBag: CopyTextPt failed, actionksname %s, parentjobid %d, virtualjobid %d',18,-1,@actionksname,@parentjobid,@virtualjobid)
			RETURN -1
		END


		SELECT	@scriptxmlpt = KSScriptXMLPt FROM dbo.KSScript WHERE Name = @actionksname AND VersID = @versid AND LangID = @langid
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION CreateActionFromJobBag
			COMMIT TRANSACTION CreateActionFromJobBag
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateActionFromJobBag: failed to select KSScript',18,-1)
			RETURN -1
		END
		EXEC @rc = dbo.CopyTextPt @scriptxmlpt, @scriptxmlpt OUT
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			ROLLBACK TRANSACTION CreateActionFromJobBag
			COMMIT TRANSACTION CreateActionFromJobBag
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateActionFromJobBag: CopyTextPt failed, actionksname %s, parentjobid %d, virtualjobid %d',18,-1,@actionksname,@parentjobid,@virtualjobid)
			RETURN -1
		END

		IF (@parentactionid = 0)
		BEGIN
			INSERT 	dbo.ActionTmpl (ParentActionID, ActionName, OwnerJobID, ActionIdx, VirtualJobID, 
				ChildInvokeCount, BiasedTime, PropID,
				LastSubmitTime, LastCompletionTime, ModificationTime)
				VALUES (NULL, @actionksname, @parentjobid, @actionidx, @virtualjobid, 
				0, @biasedtime, NULL, 
				NULL, NULL, @mt)
			IF (@@ERROR <> 0)
			BEGIN
				ROLLBACK TRANSACTION CreateActionFromJobBag
				COMMIT TRANSACTION CreateActionFromJobBag
				exec master..nqp_sp_error @pidx
				RAISERROR('CreateActionFromJobBag: failed to insert ActionTmpl, actionksname %s, parentjobid %d, virtualjobid %d',18,-1,@actionksname,@parentjobid,@virtualjobid)
				RETURN -1
			END
			SELECT 	@parentactionid = @@IDENTITY
		END
		EXEC @parentpropid = dbo.CreatePropID NULL, @paramxmlpt, NULL, NULL, NULL, NULL
		IF (@@ERROR<>0 OR @parentpropid = -1 OR @parentpropid IS NULL) 
		BEGIN
			ROLLBACK TRANSACTION CreateActionFromJobBag
			COMMIT TRANSACTION CreateActionFromJobBag
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateActionFromJobBag: failed to CreatePropID for @paramxmlpt, actionksname %s, parentjobid %d, virtualjobid %d',18,-1,@actionksname,@parentjobid,@virtualjobid)
			RETURN -1
		END

		INSERT 	dbo.ActionParentProperty (ActionID, VersID, PropID) 
			VALUES	(@parentactionid, @versid, @parentpropid)
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION CreateActionFromJobBag
			COMMIT TRANSACTION CreateActionFromJobBag
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateActionFromJobBag: failed to insert ActionParentProperty, actionksname %s, parentjobid %d, virtualjobid %d',18,-1,@actionksname,@parentjobid,@virtualjobid)
			RETURN -1
		END

		INSERT	dbo.ActionBaseScript (ActionID, VersID, LangID, ActionScriptXMLPt)
			VALUES (@parentactionid, @versid, @langid, @scriptxmlpt)
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION CreateActionFromJobBag
			COMMIT TRANSACTION CreateActionFromJobBag
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateActionFromJobBag: failed to insert ActionBaseScript, actionksname %s, parentjobid %d, virtualjobid %d',18,-1,@actionksname,@parentjobid,@virtualjobid)
			RETURN -1
		END

		SELECT @countvers = @countvers - 1
	END
	SET ROWCOUNT 0


END

UPDATE dbo.Job
	SET Status = Status | 0x01000000, ModificationTime = @mt

	WHERE JobID = @parentjobid
IF (@@ERROR <>0)
BEGIN
	ROLLBACK TRANSACTION CreateActionFromJobBag
	COMMIT TRANSACTION CreateActionFromJobBag
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionFromJobBag: failed to set Job.Status, parentjobid %d', 18, -1, @parentjobid)
	RETURN -1
END



DECLARE childaction_cursor CURSOR FOR
	SELECT 	JobID FROM dbo.Job
	WHERE	ParentJobID = @parentjobid AND Status & 0x08000000=0
OPEN childaction_cursor
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CreateActionFromJobBag
	COMMIT TRANSACTION CreateActionFromJobBag
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionFromJobBag: failed to open childaction_cursor',18,-1)
	RETURN -1
END
FETCH NEXT FROM childaction_cursor INTO @childjobid
WHILE (@@FETCH_STATUS = 0)
BEGIN
	EXEC @rc = dbo.CreateChildActionFromParent @childjobid, @parentactionid, @status 
		
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		DEALLOCATE childaction_cursor
		ROLLBACK TRANSACTION CreateActionFromJobBag
		COMMIT TRANSACTION CreateActionFromJobBag
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateActionFromJobBag: CreateChildActionFromParent failed, actionksname %s, parentjobid %d, virtualjobid %d',18,-1,@actionksname,@parentjobid,@virtualjobid)
		RETURN -1
	END
	FETCH NEXT FROM childaction_cursor INTO @childjobid
END
DEALLOCATE childaction_cursor

IF (@nq_debug = 1)
BEGIN
	EXEC @rc = dbo.verifyParentAction @parentactionid, 'CreateActionFromJobBag'
	IF (@@trancount = 0) 
	BEGIN
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
END

COMMIT TRANSACTION CreateActionFromJobBag
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


