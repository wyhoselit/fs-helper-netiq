IF OBJECT_ID ( 'dbo.ViewExistOnMachine', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[ViewExistOnMachine]
GO


CREATE PROCEDURE [dbo].[ViewExistOnMachine]
	@machineobjid int,
	@viewid int,
	@cnt int output
WITH ENCRYPTION
AS
SET NOCOUNT ON
IF NOT EXISTS (SELECT * FROM dbo.Views WHERE ViewID=@viewid)
BEGIN
  RAISERROR('ViewExistOnMachine: invalid viewid %d', 18, -1, @viewid)
  RETURN -1
END
IF NOT EXISTS (SELECT * FROM dbo.Object WHERE ObjID=@machineobjid AND TypeID IN (SELECT TypeID from dbo.fnListAllMachineType(0) )
	
	AND Status & 0x08000000 <> 0x08000000)
BEGIN
  RAISERROR('ViewExistOnMachine: invalid machineobjid %d', 18, -1, @machineobjid)
  RETURN -1
END
SELECT @cnt=COUNT(*)
  FROM dbo.Views V (NOLOCK), dbo.ViewHierarchy H (NOLOCK), dbo.Object O (NOLOCK)
  WHERE V.ViewID=@viewid AND
	H.ViewID=@viewid AND
	H.ObjID=O.ObjID AND
	O.RootMachineObjID=@machineobjid AND
	O.Status & 0x08000000 <> 0x08000000 AND
	H.Status & 0x08000000 <> 0x08000000
IF (@cnt > 1)
BEGIN
  RAISERROR('ViewExistOnMachine: found corrupted ViewHierarchy table, machine %d, viewid %d, cnt %d',
	18, -1, @machineobjid, @viewid, @cnt)
  RETURN -1
END
RETURN 0


GO


