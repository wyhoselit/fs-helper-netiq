IF OBJECT_ID ( 'dbo.SetRoleKSCategory', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[SetRoleKSCategory]
GO




CREATE PROCEDURE [dbo].[SetRoleKSCategory]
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

INSERT dbo.SRoleKS(RoleID,KSCategory) VALUES (@role1,@KSCat1)
IF (@cnt > 1)
  INSERT dbo.SRoleKS(RoleID,KSCategory) VALUES (@role2,@KSCat2)
IF (@cnt > 2)
  INSERT dbo.SRoleKS(RoleID,KSCategory) VALUES (@role3,@KSCat3)
IF (@cnt > 3)
  INSERT dbo.SRoleKS(RoleID,KSCategory) VALUES (@role4,@KSCat4)
IF (@cnt > 4)
  INSERT dbo.SRoleKS(RoleID,KSCategory) VALUES (@role5,@KSCat5)
IF (@cnt > 5)
  INSERT dbo.SRoleKS(RoleID,KSCategory) VALUES (@role6,@KSCat6)
IF (@cnt > 6)
  INSERT dbo.SRoleKS(RoleID,KSCategory) VALUES (@role7,@KSCat7)
IF (@cnt > 7)
  INSERT dbo.SRoleKS(RoleID,KSCategory) VALUES (@role8,@KSCat8)
IF (@cnt > 8)
  INSERT dbo.SRoleKS(RoleID,KSCategory) VALUES (@role9,@KSCat9)
IF (@cnt > 9)
  INSERT dbo.SRoleKS(RoleID,KSCategory) VALUES (@role10,@KSCat10)
RETURN 0


GO


