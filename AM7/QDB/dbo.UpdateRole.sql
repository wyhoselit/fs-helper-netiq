IF OBJECT_ID ( 'dbo.UpdateRole', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateRole]
GO


CREATE PROCEDURE [dbo].[UpdateRole]
	@roleid int,
	@rolename varchar(128),
	@specificviews int,
	@rights int
WITH ENCRYPTION
AS
SELECT @roleid=RoleID FROM dbo.SRole WHERE RoleID=@roleid
IF (@@rowcount <>1)
BEGIN
  RAISERROR('UpdateRole: failed to update a role with roleid %d', 18, -1, @roleid)
  RETURN -1
END
ELSE
BEGIN
  UPDATE dbo.SRole SET RoleName = @rolename, SpecificViews = @specificviews, Rights = @rights WHERE RoleID = @roleid
  IF (@@ERROR <> 0)
  BEGIN
     RAISERROR('UpdateRole: failed to update role with roleid : %d', 18, -1, @roleid)
  RETURN -1
  END
END
RETURN 0


GO


