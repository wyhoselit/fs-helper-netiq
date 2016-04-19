IF OBJECT_ID ( 'dbo.GetMachineStatus', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetMachineStatus]
GO


CREATE PROCEDURE [dbo].[GetMachineStatus]
	@machineobjid int,
	@status int output
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @pidx int, @stime int
exec master..nqp_sp_try 'GetMachineStatus', @pidx output, @stime output

SELECT @status=Status FROM dbo.Object(NOLOCK) WHERE ObjID=@machineobjid 
	AND TypeID in (SELECT TypeID from dbo.fnListAllMachineType(0) )
	
	 AND Status&0x08000000=0
IF (@@ROWCOUNT<>1)
BEGIN
  exec master..nqp_sp_error @pidx 
  RAISERROR('GetMachineStatus: invalid machineobjid %d',18,-1,@machineobjid)
  RETURN -1
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


