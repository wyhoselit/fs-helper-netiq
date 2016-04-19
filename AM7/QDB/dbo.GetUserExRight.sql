IF OBJECT_ID ( 'dbo.GetUserExRight', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetUserExRight]
GO


CREATE PROCEDURE [dbo].[GetUserExRight]
	@roleid int
WITH ENCRYPTION
AS
IF NOT EXISTS (SELECT * FROM dbo.SRole WHERE RoleID = @roleid)
BEGIN
  RAISERROR('GetRoleExRight: invalid roleid %d',18,-1,@roleid)
  RETURN -1
END
SELECT @roleid, MachineObjID, Name, RightID FROM dbo.SExRight S, dbo.Object O WHERE S.RoleID = @roleid AND O.ObjID = S.MachineObjID
IF (@@ERROR<>0)
BEGIN
  RAISERROR('GetRoleExRight: failed to retrieve exright for roleid %d',18,-1,@roleid)
  RETURN -1
END
RETURN 0


GO


