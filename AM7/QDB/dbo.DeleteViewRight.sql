IF OBJECT_ID ( 'dbo.DeleteViewRight', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteViewRight]
GO


CREATE PROCEDURE [dbo].[DeleteViewRight]
	@cnt int,
    @viewid int,
	@r1 int, @a1 int,
	@r2 int, @a2 int,
	@r3 int, @a3 int,
	@r4 int, @a4 int,
	@r5 int, @a5 int,
	@r6 int, @a6 int,
	@r7 int, @a7 int,
	@r8 int, @a8 int,
	@r9 int, @a9 int,
	@r10 int,@a10 int
WITH ENCRYPTION
AS 
IF (@cnt < 1) OR (@cnt > 10)
BEGIN
  RAISERROR('DeleteViewRight: invalid cnt %d',18,-1,@cnt)
  RETURN -1
END

DELETE dbo.SRoleRight WHERE RoleID=@r1 AND ViewID=@viewid AND RightID = @a1
IF (@cnt > 1)
  DELETE dbo.SRoleRight WHERE RoleID=@r2 AND ViewID=@viewid AND RightID = @a2
IF (@cnt > 2)
  DELETE dbo.SRoleRight WHERE RoleID=@r3 AND ViewID=@viewid AND RightID = @a3
IF (@cnt > 3)
  DELETE dbo.SRoleRight WHERE RoleID=@r4 AND ViewID=@viewid AND RightID = @a4
IF (@cnt > 4)
  DELETE dbo.SRoleRight WHERE RoleID=@r5 AND ViewID=@viewid AND RightID = @a5
IF (@cnt > 5)
  DELETE dbo.SRoleRight WHERE RoleID=@r6 AND ViewID=@viewid AND RightID = @a6
IF (@cnt > 6)
  DELETE dbo.SRoleRight WHERE RoleID=@r7 AND ViewID=@viewid AND RightID = @a7
IF (@cnt > 7)
  DELETE dbo.SRoleRight WHERE RoleID=@r8 AND ViewID=@viewid AND RightID = @a8
IF (@cnt > 8)
  DELETE dbo.SRoleRight WHERE RoleID=@r9 AND ViewID=@viewid AND RightID = @a9
IF (@cnt > 9)
  DELETE dbo.SRoleRight WHERE RoleID=@r10 AND ViewID=@viewid AND RightID = @a10
RETURN 0


GO


