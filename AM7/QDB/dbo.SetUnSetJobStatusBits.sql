IF OBJECT_ID ( 'dbo.SetUnSetJobStatusBits', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[SetUnSetJobStatusBits]
GO


CREATE PROCEDURE [dbo].[SetUnSetJobStatusBits]
	@machineobjid int,
	@andmask int,
	@ormask int
WITH ENCRYPTION
AS

IF APP_NAME() = 'NetIQms'
BEGIN
	IF (@ormask  & 0x20000000 <> 0) 
		SET @ormask  = @ormask  & 0xDFFFFFFF
	IF (@andmask & 0x20000000 <> 0) 
		SET @andmask = @andmask & 0xDFFFFFFF
END

DECLARE @mt int, @jobid int
DECLARE @pidx int, @stime int
DECLARE @dummy int
DECLARE @rc int
exec master..nq_time @mt output
exec master..nqp_sp_try 'SetUnSetJobStatusBits', @pidx output, @stime output

BEGIN TRANSACTION SetUnSetJobStatusBits
SAVE TRANSACTION SetUnSetJobStatusBits

SELECT @dummy = 1 FROM dbo.Job (TABLOCKX)
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION SetUnSetJobStatusBits
	COMMIT TRANSACTION SetUnSetJobStatusBits
	exec master..nqp_sp_error @pidx
	RAISERROR('SetUnSetJobStatusBits: failed to lock Job table with objid %d, andmask 0x%x, ormask 0x%x',
		18,-1,@machineobjid, @andmask, @ormask)
	RETURN -1
END

UPDATE dbo.Job
	SET Status = ((Status & @andmask) | @ormask), ModificationTime = @mt
	WHERE MachineObjID=@machineobjid 
	AND ParentJobID IS NOT NULL
	AND Status&0x08000000=0

IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION SetUnSetJobStatusBits
	COMMIT TRANSACTION SetUnSetJobStatusBits
	exec master..nqp_sp_error @pidx
	RAISERROR('SetUnSetJobStatusBits: failed with objid %d, andmask 0x%x, ormask 0x%x',
		18,-1,@machineobjid, @andmask, @ormask)
	RETURN -1
END


IF (@ormask&0x20000000=0x20000000  OR (@andmask&0x20000000=0 AND @ormask&20000000=0))
BEGIN
	UPDATE J SET Status = Status | 0x00000800 
        FROM dbo.Job J
	WHERE 	J.JobID IN 
		(SELECT distinct ParentJobID FROM dbo.Job (NOLOCK)
			WHERE MachineObjID=@machineobjid 
			AND ParentJobID IS NOT NULL  
			AND Status&0x08000000=0)
		AND J.Status & 0x08000000=0 
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION SetUnSetJobStatusBits
		COMMIT TRANSACTION SetUnSetJobStatusBits
		exec master..nqp_sp_error @pidx
		RAISERROR('SetUnSetJobStatusBits: update job status @jobid = %d, objid %d, andmask 0x%x, ormask 0x%x',
			18,-1,@jobid, @machineobjid, @andmask, @ormask)
		RETURN -1
	END
END

COMMIT TRANSACTION SetUnSetJobStatusBits
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


