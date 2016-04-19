IF OBJECT_ID ( 'dbo.DeleteKPW', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteKPW]
GO


CREATE PROCEDURE [dbo].[DeleteKPW]
	@machineobjid int
WITH ENCRYPTION
AS
DELETE dbo.KPW WHERE MachineObjID=@machineobjid
IF (@@ERROR <> 0)
BEGIN
  RAISERROR('DeleteKPW: failed to delete entries for machineobjid %d', 18, -1, @machineobjid)
  RETURN -1
END
RETURN 0 


GO


