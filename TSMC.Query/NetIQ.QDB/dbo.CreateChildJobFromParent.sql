IF OBJECT_ID ( 'dbo.CreateChildJobFromParent', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateChildJobFromParent]
GO


CREATE PROCEDURE [dbo].[CreateChildJobFromParent]
	@parentjobid int,
	@versid int,
	@machineobjid int,
	@viewid int 
WITH ENCRYPTION
AS

DECLARE @ksname varchar(256)
DECLARE @rc int
DECLARE @cjobid int
DECLARE @stime int, @pidx int, @mt int, @now int
DECLARE @nq_debug int
exec master..nqp_sp_try 'CreateChildJobFromParent', @pidx output, @stime output
EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	RAISERROR('failed dbo.GetGlobalPref 9999; @rc %d.', 18, -1, @rc)
	exec master..nqp_sp_error @pidx
	RETURN -1
END
SELECT @ksname = KSName 
	FROM dbo.Job
	WHERE JobID = @parentjobid
IF (@@ROWCOUNT<>1 OR @@ERROR <> 0)
BEGIN
	RAISERROR('CreateChildJobFromParent: invalid jobid %d',18,-1,@parentjobid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

EXEC @rc = dbo.CheckJobObjectFromMonitoringPolicy @ksname, @versid, @machineobjid 
IF (@rc = 0)
BEGIN
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0 
END

BEGIN TRANSACTION CreateChildJobFromParent
SAVE TRANSACTION CreateChildJobFromParent


UPDATE dbo.Job
	SET Status = Status & 0x00100000 |
	(CASE WHEN Status & 0x09000000 = 0x09000000  THEN 0x41000002 
	WHEN Status & 0x08000000 = 0x08000000  THEN 0x40000002 ELSE Status END),
	MachineObjID = CASE WHEN Status & 0x08000000 = 0x08000000  THEN @machineobjid ELSE MachineObjID END
	WHERE JobID = @parentjobid
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION CreateChildJobFromParent
	COMMIT TRANSACTION CreateChildJobFromParent
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateChildJobFromParent: Error updating Status of ParentJob = %d', 18,-1, @parentjobid)
	RETURN -1
END

EXEC @rc = dbo.CreateChildJob @cjobid OUTPUT, @parentjobid, @machineobjid, @viewid, 2, @versid, 0
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION CreateChildJobFromParent
	COMMIT TRANSACTION CreateChildJobFromParent
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateChildJobFromParent: Error executing CreateChildJob for parent JobID = %d, MachineObjID = %d', 18,-1, @parentjobid, @machineobjid)
	RETURN -1
END


EXEC @rc=dbo.CreateJobObjectFromMonitoringPolicy @cjobid, @viewid, @machineobjid
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION CreateChildJobFromParent
	COMMIT TRANSACTION CreateChildJobFromParent
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateChildJobFromParent: Error executing CreateJobObjectFromMonitoringPolicy for JobID = %d', 18,-1, @cjobid)
	RETURN -1
END

IF EXISTS (Select * From dbo.Object O, dbo.fnListAllMachineType(2) f Where O.TypeID = f.TypeID and ObjID = @machineobjid)
Begin
	Declare @childjobid int
	DECLARE childjob_cursor CURSOR FOR
	SELECT JobID FROM dbo.Job WHERE MasterJobID = @cjobid AND Status & 0x08000000=0 

	OPEN childjob_cursor
	IF (@@ERROR<>0)
	BEGIN
		DEALLOCATE childjob_cursor
		ROLLBACK TRANSACTION CreateChildJobFromParent
		COMMIT TRANSACTION CreateChildJobFromParent
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateChildJobFromParent: select failed for Job cursor',18,-1)
		RETURN -1
	END
	FETCH NEXT FROM childjob_cursor INTO @childjobid
	WHILE (@@FETCH_STATUS = 0)
	BEGIN

		Declare @jobid_ret int
		EXEC @rc=dbo.CreateJobObjectFromMonitoringPolicy @childjobid, @viewid, @machineobjid
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			DEALLOCATE childjob_cursor
			ROLLBACK TRANSACTION CreateChildJobFromParent
			COMMIT TRANSACTION CreateChildJobFromParent
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateChildJobFromParent: Error executing CreateJobObjectFromMonitoringPolicy for JobID = %d', 18,-1, @cjobid)
			RETURN -1
		END
		FETCH NEXT FROM childjob_cursor INTO @childjobid
	END
	DEALLOCATE childjob_cursor
End


EXEC @rc = dbo.CreateChildJobAction @parentjobid, @cjobid
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION CreateChildJobFromParent
	COMMIT TRANSACTION CreateChildJobFromParent
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateChildJobFromParent: Error executing CreateChildJobAction for JobID = %d', 18,-1, @cjobid)
	RETURN -1
END
IF (@nq_debug = 1)
BEGIN
	EXEC dbo.verifyJob @cjobid, 'CreateChildJobFromParent'
	IF (@@trancount = 0) 
	BEGIN
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
END
COMMIT TRANSACTION CreateChildJobFromParent
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


