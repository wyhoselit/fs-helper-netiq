IF OBJECT_ID ( 'dbo.uiChangeJobStatus', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[uiChangeJobStatus]
GO


CREATE PROCEDURE [dbo].[uiChangeJobStatus]
	@jobid int,
	@newstatus int,	
	@origstatus int,
	@actualstatus int output,  
	@accountName nvarchar(256) = ''
WITH ENCRYPTION
AS
DECLARE  @machineobjid int
DECLARE @rc int, @pidx int, @stime int
exec master..nqp_sp_try 'uiChangeJobStatus', @pidx output, @stime output

SELECT  @machineobjid = MachineObjID  FROM dbo.Job WHERE JobID = @jobid AND Status&0x08000000=0
IF ((@@ROWCOUNT <> 1) OR (@@ERROR <> 0))
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('uiChangeJobStatus: invalid jobid %d', 18, -1, @jobid)
	RETURN -1
END




exec @rc = dbo.nqListUserRole
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('uiChangeJobStatus: nqListUserRole err. jobid %d', 18, -1, @jobid)
	RETURN -1023
END



IF EXISTS(SELECT * FROM dbo.SExRight S, dbo.SUserRole R WHERE S.RoleID = R.RoleID AND MachineObjID = @machineobjid AND RightID = 1001 AND UserName=USER_NAME())
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('uiChangeJobStatus: User does not have the right to start and stop jobs on machineobjid %d', 18, -1, @machineobjid)
	RETURN -1023
END

BEGIN TRANSACTION uiChangeJobStatus
SAVE TRANSACTION uiChangeJobStatus
SELECT @rc=0 FROM dbo.Job(TABLOCKX) 


EXEC @rc = dbo.uiChangeJobStatusEx @jobid, @newstatus, @origstatus, @actualstatus out, 0, @accountName
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION uiChangeJobStatus
	COMMIT TRANSACTION uiChangeJobStatus
	RAISERROR('uiChangeJobStatus: uiChangeJobStatusEx failed', 18, -1)
	exec master..nqp_sp_error @pidx
	RETURN -1
END
ELSE
BEGIN
	COMMIT TRANSACTION uiChangeJobStatus
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
END


GO


