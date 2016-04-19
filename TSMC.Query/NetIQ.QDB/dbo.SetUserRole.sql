IF OBJECT_ID ( 'dbo.SetUserRole', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[SetUserRole]
GO


CREATE PROCEDURE [dbo].[SetUserRole]
	@loginname varchar(128),
	@roleid int output,
	@rolename varchar(128),
	@specificviews int,
	@rights int
WITH ENCRYPTION
AS
DECLARE @username varchar(128), @rc int

SELECT @username=user_name()
IF (@username IS NULL)
BEGIN
  RAISERROR('SetUserRole: invalid loginname %s',18,-1,@loginname)
  RETURN -1
END

SELECT @roleid = NULL
SELECT @roleid=RoleID FROM dbo.SRole WHERE RoleName=@rolename
IF (@@rowcount <>1)
BEGIN
  EXEC @rc = dbo.CreateRole @roleid out, @rolename, @specificviews, @rights
  IF (@rc <> 0)
  BEGIN
    RAISERROR('SetUserRole: failed to add a role named %s', 18, -1, @rolename)
    RETURN -1
  END
END
ELSE
BEGIN
  UPDATE dbo.SRole SET SpecificViews = @specificviews, Rights = @rights WHERE RoleID = @roleid
  IF (@@ERROR <> 0)
  BEGIN
    RAISERROR('SetUserRole: failed to update role for user : %s', 18, -1, @loginname)
    RETURN -1
  END
END
DELETE dbo.SUser WHERE UserName=@username
IF (@@ERROR <> 0)
BEGIN
  RAISERROR('SetUserRole: failed to remove user %s from SUser', 18, -1, @loginname)
  RETURN -1
END
INSERT dbo.SUser (UserName, Status) VALUES (@username, 0) 
IF (@@ERROR <> 0)
BEGIN
  RAISERROR('SetUserRole: failed to create a user named %s', 18, -1, @loginname)
  RETURN -1
END
INSERT dbo.SUserRole (UserName, RoleID) VALUES (@username, @roleid) 
IF (@@ERROR <> 0)
BEGIN
  RAISERROR('SetUserRole: failed to create a user named %s', 18, -1, @loginname)
  RETURN -1
END
RETURN 0


GO


