IF OBJECT_ID ( 'dbo.CreateRole', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateRole]
GO


CREATE PROCEDURE [dbo].[CreateRole]
	@roleid int out,
	@rolename varchar(128),
	@specificview int,	
	@right int
WITH ENCRYPTION
AS
INSERT dbo.SRole (RoleName, SpecificViews, Rights) VALUES (@rolename, @specificview, @right)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CreateRole: failed to create a role named %s',18,-1,@rolename)
  RETURN -1
END
SELECT @roleid=@@IDENTITY
RETURN 0


GO


