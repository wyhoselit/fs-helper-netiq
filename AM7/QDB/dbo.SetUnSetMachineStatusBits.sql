IF OBJECT_ID ( 'dbo.SetUnSetMachineStatusBits', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[SetUnSetMachineStatusBits]
GO


CREATE PROCEDURE [dbo].[SetUnSetMachineStatusBits]
	@machineobjid int,
	@andmask int,
	@ormask int
WITH ENCRYPTION
AS
DECLARE @mt int
DECLARE @pidx int, @stime int
exec master..nq_time @mt output
exec master..nqp_sp_try 'SetUnSetMachineStatusBits', @pidx output, @stime output

BEGIN TRANSACTION SetUnSetMachineStatusBits
SAVE TRANSACTION SetUnSetMachineStatusBits
UPDATE dbo.Object
	SET Status = ((Status & @andmask) | @ormask)
	WHERE ObjID=@machineobjid
	AND TypeID in (SELECT TypeID from dbo.fnListAllMachineType(0) )

	AND Status&0x08000000=0
IF (@@ERROR <> 0 OR @@ROWCOUNT <> 1)
BEGIN
	ROLLBACK TRANSACTION SetUnSetMachineStatusBits
	COMMIT TRANSACTION SetUnSetMachineStatusBits
	exec master..nqp_sp_error @pidx
	RAISERROR('SetUnSetMachineStatusBits: failed with objid %u, andmask 0x%x, ormask 0x%x',
		18,-1,@machineobjid, @andmask, @ormask)
	RETURN -1
END
IF ((@andmask = -193) AND (@ormask = 0))  
BEGIN
	
	UPDATE dbo.Job
		SET 	ModificationTime = @mt,
			Status = CASE WHEN Status&0x20000000 = 0x20000000 THEN Status&0xDFFFFFFF ELSE Status END
		WHERE MachineObjID = @machineobjid
		AND (Status & 0x08000002 = 0x2 OR Status & 0x08000008 = 0x8) 
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION SetUnSetMachineStatusBits
		COMMIT TRANSACTION SetUnSetMachineStatusBits
		exec master..nqp_sp_error @pidx
		RAISERROR('SetUnSetMachineStatusBits: failed to update jobs modtime/status with objid %u, andmask 0x%x, ormask 0x%x',
			18,-1,@machineobjid, @andmask, @ormask)
		RETURN -1
	END
END


COMMIT TRANSACTION SetUnSetMachineStatusBits
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


