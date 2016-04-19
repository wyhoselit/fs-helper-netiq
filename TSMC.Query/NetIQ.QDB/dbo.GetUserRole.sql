IF OBJECT_ID ( 'dbo.GetUserRole', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetUserRole]
GO


CREATE PROCEDURE [dbo].[GetUserRole]
	@loginname varchar(128),
	@roleid int output,
	@rolename varchar(128) output,
	@specificviews int output,
	@rights int output
WITH ENCRYPTION
AS
DECLARE @username varchar(128)

SELECT @username=user_name()
IF (@username IS NULL)
BEGIN
  RAISERROR('GetUserRole: invalid loginname %s',18,-1,@loginname)
  RETURN -1019
END
SELECT @username = name FROM sysusers WHERE name = @username
IF (@@rowcount <> 1)
BEGIN
  RAISERROR('GetUserRole: invalid username %s',18,-1,@username)
  RETURN -1019
END
SELECT distinct @roleid=R.RoleID,@rolename=R.RoleName,@specificviews=R.SpecificViews,@rights=Rights
  FROM dbo.SUser U, dbo.SRole R
  WHERE U.UserName = @username AND U.RoleID=R.RoleID 
IF (@@rowcount <> 1 )
BEGIN 
  RAISERROR('GetUserRole: failed to get role for username %s', 18, -1, @username)
  RETURN -1
END
RETURN 0


GO


