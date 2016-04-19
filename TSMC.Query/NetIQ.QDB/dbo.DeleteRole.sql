IF OBJECT_ID ( 'dbo.DeleteRole', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteRole]
GO


CREATE PROCEDURE [dbo].[DeleteRole]
	@roleid int
WITH ENCRYPTION
AS
BEGIN TRANSACTION DeleteRole
SAVE TRANSACTION DeleteRole
DELETE dbo.SRoleView WHERE RoleID=@roleid
IF (@@ERROR<>0)
BEGIN
  ROLLBACK TRANSACTION DeleteRole
  COMMIT TRANSACTION DeleteRole
  RAISERROR('DeleteRole: failed to delete SRoleView for roleid %d',18,-1,@roleid)
  RETURN -1
END
DELETE dbo.SRoleRight WHERE RoleID=@roleid
IF (@@ERROR<>0)
BEGIN
  ROLLBACK TRANSACTION DeleteRole
  COMMIT TRANSACTION DeleteRole
  RAISERROR('DeleteRole: failed to delete SRoleRight for roleid %d',18,-1,@roleid)
  RETURN -1
END
DELETE dbo.SUserRole WHERE RoleID=@roleid
IF (@@ERROR<>0)
BEGIN
  ROLLBACK TRANSACTION DeleteRole
  COMMIT TRANSACTION DeleteRole
  RAISERROR('DeleteRole: failed to delete SUserRole for roleid %d',18,-1,@roleid)
  RETURN -1
END
DELETE dbo.SUser WHERE RoleID=@roleid
IF (@@ERROR<>0)
BEGIN
  ROLLBACK TRANSACTION DeleteRole
  COMMIT TRANSACTION DeleteRole
  RAISERROR('DeleteRole: failed to delete SUser for roleid %d',18,-1,@roleid)
  RETURN -1
END
DELETE dbo.SRole WHERE RoleID=@roleid
IF (@@ERROR<>0)
BEGIN
  ROLLBACK TRANSACTION DeleteRole
  COMMIT TRANSACTION DeleteRole
  RAISERROR('DeleteRole: failed to delete SRole for roleid %d',18,-1,@roleid)
  RETURN -1
END
COMMIT TRANSACTION DeleteRole
RETURN 0


GO


