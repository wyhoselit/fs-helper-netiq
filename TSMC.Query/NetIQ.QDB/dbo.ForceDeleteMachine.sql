IF OBJECT_ID ( 'dbo.ForceDeleteMachine', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[ForceDeleteMachine]
GO


CREATE PROCEDURE [dbo].[ForceDeleteMachine]
	@machineobjid int
WITH ENCRYPTION
AS
DECLARE @rc int, @msremain int, @mslist varchar(255)
IF NOT EXISTS (SELECT ObjID FROM dbo.Object WHERE ObjID=@machineobjid 
	AND TypeID IN (SELECT TypeID from dbo.fnListAllMachineType(0) )
	AND Status&0x08000000=0)
BEGIN
  RAISERROR('ForceDeleteMachine: invalid machineobjid %d',18,-1,@machineobjid)
  RETURN -1
END

BEGIN TRANSACTION ForceDeleteMachine
SAVE TRANSACTION ForceDeleteMachine

EXEC @rc = dbo.DeleteObject @machineobjid, 0, 1, @msremain output, @mslist output
IF (@rc <> 0)
BEGIN
  ROLLBACK TRANSACTION ForceDeleteMachine
  COMMIT TRANSACTION ForceDeleteMachine
  RETURN @rc
END
COMMIT TRANSACTION ForceDeleteMachine
RETURN 0


GO


