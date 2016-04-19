IF OBJECT_ID ( 'dbo.GetMachineNameByMachineObjID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetMachineNameByMachineObjID]
GO


CREATE PROCEDURE [dbo].[GetMachineNameByMachineObjID]
	@machineobjid int,
	@machinename varchar(128 ) out
WITH ENCRYPTION
AS
SELECT @machinename=Name
  FROM dbo.Object (NOLOCK)
  WHERE ObjID=@machineobjid AND TypeID in (SELECT TypeID from dbo.fnListAllMachineType(0) )

	AND Status&0x08000000=0
IF (@@ROWCOUNT<>1)
BEGIN
  RAISERROR('GetMachineNameByMachineObjID: invalid machineobjid %d',18,-1,@machineobjid)
  RETURN -1
END
RETURN 0


GO


