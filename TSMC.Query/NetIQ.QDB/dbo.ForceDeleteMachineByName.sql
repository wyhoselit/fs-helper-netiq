IF OBJECT_ID ( 'dbo.ForceDeleteMachineByName', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[ForceDeleteMachineByName]
GO


CREATE PROCEDURE [dbo].[ForceDeleteMachineByName]
	@name varchar(128)
WITH ENCRYPTION
AS
DECLARE @rc int, @machineobjid int
SELECT @name=UPPER(@name)
SELECT @machineobjid=ObjID FROM dbo.Object WHERE Name=@name 
		AND TypeID IN (SELECT TypeID from dbo.fnListAllMachineType(0) )
		AND Status&0x08000000=0
IF (@@ROWCOUNT<>1)
BEGIN
  RAISERROR('ForceDeleteMachineByName: invalid valid machinename %s',18,-1,@name)
  RETURN -1
END
EXEC @rc = dbo.ForceDeleteMachine @machineobjid
IF (@rc <> 0)
BEGIN
  RAISERROR('ForceDeleteMachineByName: invalid machinename %s', 18,-1,@name)
  RETURN -1
END
RETURN 0


GO


