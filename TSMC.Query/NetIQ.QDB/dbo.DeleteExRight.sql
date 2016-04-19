IF OBJECT_ID ( 'dbo.DeleteExRight', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteExRight]
GO


CREATE PROCEDURE [dbo].[DeleteExRight] 
     @roleid int,
     @machineobjid int,
     @rightid  int
WITH ENCRYPTION
AS
DELETE dbo.SExRight WHERE RoleID = @roleid AND MachineObjID = @machineobjid AND RightID = @rightid
IF (@@ERROR<>0)
BEGIN
  RAISERROR('DeleteExRight: Failed to delete exceptional right %d',18,-1, @rightid)
  RETURN -1
END
RETURN 0


GO


