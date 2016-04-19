IF OBJECT_ID ( 'dbo.DeleteRoleViewByRoleID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteRoleViewByRoleID]
GO


CREATE PROCEDURE [dbo].[DeleteRoleViewByRoleID]
	@roleid int
WITH ENCRYPTION
AS
DELETE dbo.SRoleView WHERE RoleID=@roleid
IF (@@ERROR<>0)
BEGIN
  RAISERROR('DeleteRoleViewByRoleID: failed for roleid %d',18,-1,@roleid)
  RETURN -1
END
RETURN 0


GO


