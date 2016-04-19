IF OBJECT_ID ( 'dbo.SetMachineStatus', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[SetMachineStatus]
GO


CREATE PROCEDURE [dbo].[SetMachineStatus]
	@machineobjid int,
	@status int
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @mt int, @pidx int, @stime int
exec master..nq_time @mt output
exec master..nqp_sp_try 'SetMachineStatus', @pidx output, @stime output

UPDATE dbo.Object
  SET Status=@status
  WHERE ObjID=@machineobjid
	AND TypeID in (SELECT TypeID from dbo.fnListAllMachineType(0) )

	AND Status&0x08000000=0
IF (@@ROWCOUNT<>1)
BEGIN
  exec master..nqp_sp_error @pidx 
  RAISERROR('SetMachineStatus: invalid machineobjid %d',18,-1,@machineobjid)
  RETURN -1
END



if (@status &0x00002000 = 0x00002000) or (@status & 0x00008000 = 0x00008000)
begin
	declare @server varchar(128)
	declare @uid varbinary(85)
	declare @op varchar(40)

	if @status & 0x00002000 = 0x00002000
		select @op = 'Request-Maintenance-Start'
	else
		select @op = 'Request-Maintenance-Stop'

	select @server = Name
	from dbo.Object
	where ObjID = @machineobjid
	and TypeID in (2, 16)
	and Status & 0x08000000 = 0x00000000

	select @uid = suser_sid()

	insert dbo.MachineMntHistory
		select @machineobjid, @uid, @server, @op, @mt, 1, 0

	if @@error <> 0 
	begin
		exec master..nqp_sp_error @pidx 
		RAISERROR('SetMachineStatus: unable to set Maint History for %s',18,-1,@server)
		RETURN -1
	end		

end



exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


