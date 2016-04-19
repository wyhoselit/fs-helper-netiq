IF OBJECT_ID ( 'dbo.msGrayoutJobMachBits', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[msGrayoutJobMachBits]
GO


CREATE PROCEDURE [dbo].[msGrayoutJobMachBits]
	@jobid int
WITH ENCRYPTION
AS
DECLARE @mt int
DECLARE @pidx int, @stime int
DECLARE @parentjobid int, @machineobjid int
exec master..nq_time @mt output
exec master..nqp_sp_try 'msGrayoutJobMachBits', @pidx output, @stime output


SELECT @parentjobid = ParentJobID, @machineobjid = MachineObjID 
		FROM dbo.Job (NOLOCK) WHERE JobID=@jobid AND Status&0x08000000=0
IF (@@ROWCOUNT<>1)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('msGrayoutJobMachBits: invalid jobid %d',18,-1,@jobid)
  RETURN -1
END
IF (@parentjobid IS NULL)
BEGIN
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0   
END

BEGIN TRANSACTION msGrayoutJobMachBits
SAVE TRANSACTION  msGrayoutJobMachBits

IF NOT EXISTS(SELECT 1 FROM dbo.Object(NOLOCK)WHERE ObjID=@machineobjid AND Status & 0x00000040 = 0x00000040)
BEGIN
	UPDATE 	dbo.Object
	SET 	Status = Status | 0x00000040  
	WHERE 	ObjID=@machineobjid
	IF (@@ERROR <> 0 OR @@ROWCOUNT <> 1)	
	BEGIN
		ROLLBACK TRANSACTION  msGrayoutJobMachBits
		COMMIT   TRANSACTION  msGrayoutJobMachBits
		exec master..nqp_sp_error @pidx
		RAISERROR('msGrayoutJobMachBits: failed with jobid %u',18,-1,@jobid)
		RETURN -1
	END
END
COMMIT TRANSACTION msGrayoutJobMachBits
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


