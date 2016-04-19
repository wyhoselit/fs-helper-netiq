IF OBJECT_ID ( 'dbo.SetRoleRight', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[SetRoleRight]
GO


CREATE PROCEDURE [dbo].[SetRoleRight]
	@cnt int,
	@r1 int, @g1 int, @a1 int, @p1 int,
	@r2 int, @g2 int, @a2 int, @p2 int,
 	@r3 int, @g3 int, @a3 int, @p3 int,
	@r4 int, @g4 int, @a4 int, @p4 int,
	@r5 int, @g5 int, @a5 int, @p5 int,
	@r6 int, @g6 int, @a6 int, @p6 int,
	@r7 int, @g7 int, @a7 int, @p7 int,
	@r8 int, @g8 int, @a8 int, @p8 int,
	@r9 int, @g9 int, @a9 int, @p9 int,
	@r10 int, @g10 int, @a10 int, @p10 int
WITH ENCRYPTION
AS
IF (@cnt < 1 OR @cnt > 10) RETURN -1
INSERT dbo.SRoleRight(RoleID,RightID,Value,GroupID) VALUES (@r1,@g1,@a1,@p1)
IF (@cnt > 1)
  INSERT dbo.SRoleRight(RoleID,RightID,Value,GroupID) VALUES (@r2,@g2,@a2,@p2)
IF (@cnt > 2)
  INSERT dbo.SRoleRight(RoleID,RightID,Value,GroupID) VALUES (@r3,@g3,@a3,@p3)
IF (@cnt > 3)
  INSERT dbo.SRoleRight(RoleID,RightID,Value,GroupID) VALUES (@r4,@g4,@a4,@p4)
IF (@cnt > 4)
  INSERT dbo.SRoleRight(RoleID,RightID,Value,GroupID) VALUES (@r5,@g5,@a5,@p5)
IF (@cnt > 5)
  INSERT dbo.SRoleRight(RoleID,RightID,Value,GroupID) VALUES (@r6,@g6,@a6,@p6)
IF (@cnt > 6)
  INSERT dbo.SRoleRight(RoleID,RightID,Value,GroupID) VALUES (@r7,@g7,@a7,@p7)
IF (@cnt > 7)
  INSERT dbo.SRoleRight(RoleID,RightID,Value,GroupID) VALUES (@r8,@g8,@a8,@p8)
IF (@cnt > 8)
  INSERT dbo.SRoleRight(RoleID,RightID,Value,GroupID) VALUES (@r9,@g9,@a9,@p9)
IF (@cnt > 9)
  INSERT dbo.SRoleRight(RoleID,RightID,Value,GroupID) VALUES (@r10,@g10,@a10,@p10)
RETURN 0


GO


