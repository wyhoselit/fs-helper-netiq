IF OBJECT_ID ( 'dbo.DeleteRoleRight', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteRoleRight]
GO


CREATE PROCEDURE [dbo].[DeleteRoleRight]
	@cnt int,
	@r1 int, @g1 int,
	@r2 int, @g2 int,
	@r3 int, @g3 int,
	@r4 int, @g4 int,
	@r5 int, @g5 int,
	@r6 int, @g6 int,
	@r7 int, @g7 int,
	@r8 int, @g8 int,
	@r9 int, @g9 int,
	@r10 int, @g10 int
WITH ENCRYPTION
AS
IF (@cnt < 1 OR @cnt > 10) RETURN -1
DELETE dbo.SRoleRight WHERE RoleID=@r1 AND RightID=@g1
IF (@cnt > 1)
  DELETE dbo.SRoleRight WHERE RoleID=@r2 AND RightID=@g2
IF (@cnt > 2)
  DELETE dbo.SRoleRight WHERE RoleID=@r3 AND RightID=@g3
IF (@cnt > 3)
  DELETE dbo.SRoleRight WHERE RoleID=@r4 AND RightID=@g4
IF (@cnt > 4)
  DELETE dbo.SRoleRight WHERE RoleID=@r5 AND RightID=@g5
IF (@cnt > 5)
  DELETE dbo.SRoleRight WHERE RoleID=@r6 AND RightID=@g6
IF (@cnt > 6)
  DELETE dbo.SRoleRight WHERE RoleID=@r7 AND RightID=@g7
IF (@cnt > 7) 
  DELETE dbo.SRoleRight WHERE RoleID=@r8 AND RightID=@g8
IF (@cnt > 8)
  DELETE dbo.SRoleRight WHERE RoleID=@r9 AND RightID=@g9
IF (@cnt > 9)
  DELETE dbo.SRoleRight WHERE RoleID=@r10 AND RightID=@g10
RETURN 0


GO


