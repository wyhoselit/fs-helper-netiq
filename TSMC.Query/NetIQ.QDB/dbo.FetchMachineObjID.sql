IF OBJECT_ID ( 'dbo.FetchMachineObjID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchMachineObjID]
GO


CREATE PROCEDURE [dbo].[FetchMachineObjID]
	@machinename varchar(128 ),
	@machineobjid int output
WITH ENCRYPTION
AS
SELECT @machinename=UPPER(@machinename)
SELECT @machineobjid = ObjID
  FROM dbo.Object (NOLOCK)
  WHERE Name = @machinename 
   AND TypeID in (SELECT TypeID from dbo.fnListAllMachineType(0) )
	
   AND Status & 0x08000000 <> 0x08000000
IF (@@ROWCOUNT <> 1)
BEGIN
  RAISERROR('FetchMachineObjID: Not exists objid of machine %s',
	18, -1, @machinename)
  RETURN -1 
END
RETURN 0


GO


