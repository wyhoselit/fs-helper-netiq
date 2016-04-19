IF OBJECT_ID ( 'dbo.GetRoleRight', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetRoleRight]
GO


CREATE PROCEDURE [dbo].[GetRoleRight]
	@roleid int
WITH ENCRYPTION
AS
IF NOT EXISTS (SELECT * FROM dbo.SRole WHERE RoleID=@roleid)
BEGIN
  RAISERROR('GetRoleRight: invalid roleid %d',18,-1,@roleid)
  RETURN -1
END
SELECT RightID, Value FROM dbo.SRoleRight WHERE RoleID=@roleid
IF (@@ERROR<>0)
BEGIN
  RAISERROR('GetRoleRight: failed to retrieve roleright for roleid %d',18,-1,@roleid)
  RETURN -1
END
RETURN 0


GO


