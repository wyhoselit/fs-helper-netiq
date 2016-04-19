IF OBJECT_ID ( 'dbo.DeleteKPWex', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteKPWex]
GO


CREATE PROCEDURE [dbo].[DeleteKPWex]
	@machineobjid int, 
	@label varchar(255),
	@sublabel varchar(255)
WITH ENCRYPTION
AS
IF (@machineobjid IS NOT NULL)
  DELETE dbo.KPW WHERE MachineObjID=@machineobjid AND Label=@label AND SubLabel=@sublabel
ELSE
  DELETE dbo.KPW WHERE MachineObjID IS NULL AND Label=@label AND SubLabel=@sublabel
IF (@@ERROR <> 0)
BEGIN
  IF (@machineobjid IS NOT NULL)
    RAISERROR('DeleteKPW: failed to delete entries for machineobjid %d, label %s, sublabel %s', 18, -1, @machineobjid, @label, @sublabel)
  ELSE
    RAISERROR('DeleteKPW: failed to delete entries for machineobjid NULL, label %s, sublabel %s', 18, -1, @machineobjid, @label, @sublabel)
  RETURN -1
END
RETURN 0


GO


