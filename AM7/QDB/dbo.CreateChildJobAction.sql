IF OBJECT_ID ( 'dbo.CreateChildJobAction', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateChildJobAction]
GO


CREATE PROCEDURE [dbo].[CreateChildJobAction]
	@parentjobid int,
	@cjobid int
WITH ENCRYPTION
AS
DECLARE @parentactionid int
DECLARE @dummy int
DECLARE @rc int
DECLARE @stime int, @pidx int
DECLARE @versid_childjob int
exec master..nqp_sp_try 'CreateChildJobAction', @pidx output, @stime output
SELECT @versid_childjob = VersID 
	FROM dbo.Job
	WHERE JobID = @cjobid
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateChildJobAction: Failed to retrieve VersID for ChildJobID = %d', 18,-1, @cjobid)
	RETURN -1
END

DECLARE @strict_scheme int
EXEC @rc = GetActionScheme @strict_scheme OUT, @parentjobid
IF (@rc <> 0 OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RETURN -1
END

BEGIN TRANSACTION CreateChildJobAction
SAVE TRANSACTION CreateChildJobAction

IF (@strict_scheme = 0) 
BEGIN
	DECLARE parentaction_cursor CURSOR FOR
		SELECT DISTINCT A.ActionID, A.ActionIdx 
		FROM dbo.ActionTmpl A, dbo.ActionParentProperty B 
		WHERE A.OwnerJobID = @parentjobid 
		AND A.ActionID = B.ActionID
		AND B.VersID = @versid_childjob
		ORDER BY ActionIdx
	OPEN parentaction_cursor 
	IF (@@ERROR<>0)
	BEGIN
		DEALLOCATE parentaction_cursor
		ROLLBACK TRANSACTION CreateChildJobAction
		COMMIT TRANSACTION CreateChildJobAction
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateChildJobAction: Failed to open parentaction_cursor', 18,-1)
		RETURN -1
	END
	FETCH NEXT FROM parentaction_cursor INTO @parentactionid, @dummy
	WHILE (@@FETCH_STATUS = 0)
	BEGIN	
		EXEC @rc = dbo.CreateChildActionFromParent @cjobid, @parentactionid, NULL
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			DEALLOCATE parentaction_cursor
			ROLLBACK TRANSACTION CreateChildJobAction
			COMMIT TRANSACTION CreateChildJobAction
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateChildJobAction: Error executing CreateChildActionFromParent for ChildJobID = %d, ParentActionID = %d', 18,-1, @cjobid, @parentactionid)
			RETURN -1
		END
		FETCH NEXT FROM parentaction_cursor INTO @parentactionid, @dummy
	END
	DEALLOCATE parentaction_cursor
END

ELSE 
BEGIN
	DECLARE parentaction_cursor2 CURSOR FOR
		SELECT DISTINCT A.ActionID, A.ActionIdx 
		FROM dbo.ActionTmpl A, dbo.ActionParentProperty PP, dbo.Props P
		WHERE A.OwnerJobID = @parentjobid 
		AND A.ActionID = PP.ActionID
		AND PP.PropID  = P.PropID
		AND @versid_childjob = P.ReservedInteger2 
		ORDER BY ActionIdx
	OPEN parentaction_cursor2
	IF (@@ERROR<>0)
	BEGIN
		DEALLOCATE parentaction_cursor2
		ROLLBACK TRANSACTION CreateChildJobAction
		COMMIT TRANSACTION CreateChildJobAction
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateChildJobAction: Failed to open parentaction_cursor', 18,-1)
		RETURN -1
	END
	FETCH NEXT FROM parentaction_cursor2 INTO @parentactionid, @dummy
	WHILE (@@FETCH_STATUS = 0)
	BEGIN	
		EXEC @rc = dbo.CreateChildActionFromParent @cjobid, @parentactionid, NULL
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			DEALLOCATE parentaction_cursor
			ROLLBACK TRANSACTION CreateChildJobAction
			COMMIT TRANSACTION CreateChildJobAction
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateChildJobAction: Error executing CreateChildActionFromParent for ChildJobID = %d, ParentActionID = %d', 18,-1, @cjobid, @parentactionid)
			RETURN -1
		END
		FETCH NEXT FROM parentaction_cursor2 INTO @parentactionid, @dummy
	END
	DEALLOCATE parentaction_cursor2
END

COMMIT TRANSACTION CreateChildJobAction
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


