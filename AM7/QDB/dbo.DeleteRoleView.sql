IF OBJECT_ID ( 'dbo.DeleteRoleView', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteRoleView]
GO


CREATE PROCEDURE [dbo].[DeleteRoleView]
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
DELETE dbo.SRoleView WHERE RoleID=@r1 AND ViewID=@g1
IF (@cnt > 1)
  DELETE dbo.SRoleView WHERE RoleID=@r2 AND ViewID=@g2
IF (@cnt > 2)
  DELETE dbo.SRoleView WHERE RoleID=@r3 AND ViewID=@g3
IF (@cnt > 3)
  DELETE dbo.SRoleView WHERE RoleID=@r4 AND ViewID=@g4
IF (@cnt > 4)
  DELETE dbo.SRoleView WHERE RoleID=@r5 AND ViewID=@g5
IF (@cnt > 5)
  DELETE dbo.SRoleView WHERE RoleID=@r6 AND ViewID=@g6
IF (@cnt > 6)
  DELETE dbo.SRoleView WHERE RoleID=@r7 AND ViewID=@g7
IF (@cnt > 7)
  DELETE dbo.SRoleView WHERE RoleID=@r8 AND ViewID=@g8
IF (@cnt > 8)
  DELETE dbo.SRoleView WHERE RoleID=@r9 AND ViewID=@g9
IF (@cnt > 9)
  DELETE dbo.SRoleView WHERE RoleID=@r10 AND ViewID=@g10
RETURN 0


GO


