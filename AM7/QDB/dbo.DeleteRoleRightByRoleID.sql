IF OBJECT_ID ( 'dbo.DeleteRoleRightByRoleID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteRoleRightByRoleID]
GO


CREATE PROCEDURE [dbo].[DeleteRoleRightByRoleID]
	@roleid int
WITH ENCRYPTION
AS
DELETE dbo.SRoleRight WHERE RoleID=@roleid
IF (@@ERROR <> 0)
BEGIN
  RAISERROR('DeleteRoleRightByRoleID: failed for roleid %d',18,-1,@roleid)
  RETURN -1
END
RETURN 0


GO


