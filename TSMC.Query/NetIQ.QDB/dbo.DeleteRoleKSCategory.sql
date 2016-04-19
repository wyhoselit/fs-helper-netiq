IF OBJECT_ID ( 'dbo.DeleteRoleKSCategory', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteRoleKSCategory]
GO


CREATE PROCEDURE [dbo].[DeleteRoleKSCategory]
	@cnt int,
	@role1 int, @KSCat1 varchar(256),
	@role2 int, @KSCat2 varchar(256),
 	@role3 int, @KSCat3 varchar(256),
	@role4 int, @KSCat4 varchar(256),
	@role5 int, @KSCat5 varchar(256),
	@role6 int, @KSCat6 varchar(256),
	@role7 int, @KSCat7 varchar(256),
	@role8 int, @KSCat8 varchar(256),
	@role9 int, @KSCat9 varchar(256),
	@role10 int, @KSCat10 varchar(256)
WITH ENCRYPTION
AS
IF (@cnt < 1 OR @cnt > 10) RETURN -1

DELETE dbo.SRoleKS WHERE RoleID = @role1 AND KSCategory = @KSCat1
IF (@cnt > 1)
  DELETE dbo.SRoleKS WHERE RoleID = @role2 AND KSCategory = @KSCat2
IF (@cnt > 2)
  DELETE dbo.SRoleKS WHERE RoleID = @role3 AND KSCategory = @KSCat3
IF (@cnt > 3)
  DELETE dbo.SRoleKS WHERE RoleID = @role4 AND KSCategory = @KSCat4
IF (@cnt > 4)
  DELETE dbo.SRoleKS WHERE RoleID = @role5 AND KSCategory = @KSCat5
IF (@cnt > 5)
  DELETE dbo.SRoleKS WHERE RoleID = @role6 AND KSCategory = @KSCat6
IF (@cnt > 6)
  DELETE dbo.SRoleKS WHERE RoleID = @role7 AND KSCategory = @KSCat7
IF (@cnt > 7)
  DELETE dbo.SRoleKS WHERE RoleID = @role8 AND KSCategory = @KSCat8
IF (@cnt > 8)
  DELETE dbo.SRoleKS WHERE RoleID = @role9 AND KSCategory = @KSCat9
IF (@cnt > 9)
  DELETE dbo.SRoleKS WHERE RoleID = @role10 AND KSCategory = @KSCat10
RETURN 0


GO


