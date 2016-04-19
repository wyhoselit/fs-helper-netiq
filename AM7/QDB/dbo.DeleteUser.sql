IF OBJECT_ID ( 'dbo.DeleteUser', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteUser]
GO


CREATE PROCEDURE [dbo].[DeleteUser]
	@username varchar(128)
WITH ENCRYPTION
AS
DELETE dbo.SUser WHERE UserName = @username
IF (@@ERROR<>0)
BEGIN
  RAISERROR('DeleteUser: failed to delete user %s',18,-1,@username)
  RETURN -1
END
DELETE dbo.SUserRole WHERE UserName = @username
IF (@@ERROR<>0)
BEGIN
  RAISERROR('DeleteUser: failed to delete user %s',18,-1,@username)
  RETURN -1
END

RETURN 0


GO


