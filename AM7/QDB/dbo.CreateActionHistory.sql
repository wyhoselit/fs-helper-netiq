IF OBJECT_ID ( 'dbo.CreateActionHistory', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateActionHistory]
GO


CREATE PROCEDURE [dbo].[CreateActionHistory]
	@i_ownerjobid int,
	@i_actidx int,
	@i_eventid int,
	@i_type int
WITH ENCRYPTION
AS	
DECLARE @w_actionid int, @w_actionname varchar(256), @w_childinvokecount int,@parentjobid int
DECLARE @now int, @mt int, @pidx int, @stime int, @w_typename varchar(30), @ahid int,
	@machineobjid int, @machinename varchar(128)
EXEC master..nq_now @now output
EXEC master..nq_time @mt output
EXEC master..nqp_sp_try 'CreateActionHistory', @pidx output, @stime output


SELECT @parentjobid = ParentJobID, @machineobjid=MachineObjID FROM dbo.Job (NOLOCK) WHERE JobID=@i_ownerjobid AND Status&0x08000000=0
IF (@@ROWCOUNT <> 1 OR @parentjobid IS NULL)
BEGIN
	EXEC master..nqp_sp_error @pidx
	RAISERROR('CreateActionHistory: invalid child jobid %d',18,-1,@i_ownerjobid)
	RETURN -1
END

SELECT @machinename=Name FROM dbo.Object (NOLOCK) WHERE ObjID = @machineobjid
IF (@@ROWCOUNT<>1)
BEGIN
	EXEC master..nqp_sp_error @pidx
	RAISERROR('CreateActionHistory: Cannot retrieve machinename for objid %d',18,-1,@machineobjid)
	RETURN -1
END

SELECT @w_actionid=ActionID, @w_actionname=ActionName, @w_childinvokecount=ChildInvokeCount
	FROM dbo.ActionTmpl (NOLOCK)
	WHERE OwnerJobID = @i_ownerjobid AND ActionIdx = @i_actidx
IF (@@ROWCOUNT<>1)
BEGIN
	EXEC master..nqp_sp_error @pidx
	RAISERROR('CreateActionHistory: invalid # of entries in ActionTmpl, ownerjobid=%d, actionidx=%d',18,-1,@i_ownerjobid,@i_actidx)
	RETURN -1
END

BEGIN TRANSACTION CreateActionHistory
SAVE TRANSACTION CreateActionHistory
IF (@i_type = 1) or (@i_type = 3) 
BEGIN
	UPDATE dbo.ActionTmpl
		SET ChildInvokeCount=@w_childinvokecount+1,LastSubmitTime = @now
		WHERE ActionID = @w_actionid
	IF (@@ROWCOUNT<>1 OR @@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION CreateActionHistory
		COMMIT TRANSACTION CreateActionHistory
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateActionHistory: failed to update ActionTmpl, ownerjobid=%d, actionidx=%d',18,-1,@i_ownerjobid,@i_actidx)
		RETURN -1
	END

	IF (@i_type = 1)
		SELECT @w_typename = 'MSAction_Submit'
	ELSE
		SELECT @w_typename = 'MCAction_Submit'
END
ELSE
BEGIN
	IF (@i_type = 2) or (@i_type = 4) 
	BEGIN
		UPDATE dbo.ActionTmpl
			SET LastCompletionTime = @now
			WHERE ActionID = @w_actionid
		IF (@@ROWCOUNT<>1 OR @@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION CreateActionHistory
			COMMIT TRANSACTION CreateActionHistory
			EXEC master..nqp_sp_error @pidx
			RAISERROR('CreateActionHistory: failed to update ActionTmpl, ownerjobid=%d, actionidx=%d',18,-1,@i_ownerjobid,@i_actidx)
			RETURN -1
		END

		IF (@i_type = 2)
			SELECT @w_typename = 'MSAction_Complete'
		ELSE
			SELECT @w_typename = 'MCAction_Complete'
	END
	ELSE
	BEGIN
		ROLLBACK TRANSACTION CreateActionHistory
		COMMIT TRANSACTION CreateActionHistory
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateActionHistory: invalid type: %d',18,-1,@i_type)
		RETURN -1
	END
END
INSERT dbo.ActionHistory(ActionID, OwnerJobID, ActionIdx, EventID, KSName, LogTime, 
	Operation, ModificationTime, MachineName)
	VALUES (@w_actionid, @i_ownerjobid, @i_actidx, @i_eventid, @w_actionname, @now, @w_typename, @mt, @machinename)
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION CreateActionHistory
	COMMIT TRANSACTION CreateActionHistory
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateActionHistory: failed to create ActionHistory ahid: %d',18,-1,@ahid)
	RETURN -1
END
SELECT @ahid = @@IDENTITY
COMMIT TRANSACTION CreateActionHistory
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


