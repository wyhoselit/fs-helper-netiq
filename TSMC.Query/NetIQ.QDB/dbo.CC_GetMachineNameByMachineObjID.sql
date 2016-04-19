IF OBJECT_ID ( 'dbo.CC_GetMachineNameByMachineObjID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_GetMachineNameByMachineObjID]
GO


CREATE PROCEDURE [dbo].[CC_GetMachineNameByMachineObjID]
	@machineobjid int,
	@machinename varchar(128 ) out
WITH ENCRYPTION
AS
SELECT @machinename=Name
  FROM dbo.Object (NOLOCK)
  WHERE ObjID=@machineobjid 
	AND TypeID IN (Select TypeID from fnListAllMachineType(0) ) 
	AND Status&0x08000000=0

IF (@@ROWCOUNT<>1)
BEGIN
  RAISERROR('CC_GetMachineNameByMachineObjID: invalid machineobjid %d',18,-1,@machineobjid)
  RETURN -1
END
RETURN 0


GO


