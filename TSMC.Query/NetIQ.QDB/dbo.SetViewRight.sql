IF OBJECT_ID ( 'dbo.SetViewRight', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[SetViewRight]
GO


CREATE PROCEDURE [dbo].[SetViewRight]
	@cnt int,
	@viewid int,
	@role1 int, @right1 int, @value1 int, @g1 int,
	@role2 int, @right2 int, @value2 int, @g2 int,
	@role3 int, @right3 int, @value3 int, @g3 int,
	@role4 int, @right4 int, @value4 int, @g4 int,
	@role5 int, @right5 int, @value5 int, @g5 int,
	@role6 int, @right6 int, @value6 int, @g6 int,
	@role7 int, @right7 int, @value7 int, @g7 int,
	@role8 int, @right8 int, @value8 int, @g8 int,
	@role9 int, @right9 int, @value9 int, @g9 int,
	@role10 int, @right10 int, @value10 int, @g10 int
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'SetViewRight', @pidx output, @stime output

IF (@cnt < 1) OR (@cnt > 10)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('SetViewRight: invalid cnt %d',18,-1,@cnt)
  RETURN -1
END

IF NOT EXISTS (SELECT * FROM dbo.SRoleRight WHERE RoleID=@role1 AND ViewID=@viewid AND RightID=@right1)
  INSERT dbo.SRoleRight (RoleID, ViewID, RightID, Value, GroupID) VALUES (@role1, @viewid, @right1, @value1, @g1)
IF (@cnt > 1) AND NOT EXISTS (SELECT * FROM dbo.SRoleRight WHERE RoleID=@role2 AND ViewID=@viewid AND RightID=@right2)
  INSERT dbo.SRoleRight (RoleID, ViewID, RightID, Value, GroupID) VALUES (@role2, @viewid, @right2, @value2, @g2)
IF (@cnt > 2) AND NOT EXISTS (SELECT * FROM dbo.SRoleRight WHERE RoleID=@role3 AND ViewID=@viewid AND RightID=@right3)
  INSERT dbo.SRoleRight (RoleID, ViewID, RightID, Value, GroupID) VALUES (@role3, @viewid, @right3, @value3, @g3)
IF (@cnt > 3) AND NOT EXISTS (SELECT * FROM dbo.SRoleRight WHERE RoleID=@role4 AND ViewID=@viewid AND RightID=@right4)
  INSERT dbo.SRoleRight (RoleID, ViewID, RightID, Value, GroupID) VALUES (@role4, @viewid, @right4, @value4, @g4)
IF (@cnt > 4) AND NOT EXISTS (SELECT * FROM dbo.SRoleRight WHERE RoleID=@role5 AND ViewID=@viewid AND RightID=@right5)
  INSERT dbo.SRoleRight (RoleID, ViewID, RightID, Value, GroupID) VALUES (@role5, @viewid, @right5, @value5, @g5)
IF (@cnt > 5) AND NOT EXISTS (SELECT * FROM dbo.SRoleRight WHERE RoleID=@role6 AND ViewID=@viewid AND RightID=@right6)
  INSERT dbo.SRoleRight (RoleID, ViewID, RightID, Value, GroupID) VALUES (@role6, @viewid, @right6, @value6, @g6)
IF (@cnt > 6) AND NOT EXISTS (SELECT * FROM dbo.SRoleRight WHERE RoleID=@role7 AND ViewID=@viewid AND RightID=@right7)
  INSERT dbo.SRoleRight (RoleID, ViewID, RightID, Value, GroupID) VALUES (@role7, @viewid, @right7, @value7, @g7)
IF (@cnt > 7) AND NOT EXISTS (SELECT * FROM dbo.SRoleRight WHERE RoleID=@role8 AND ViewID=@viewid AND RightID=@right8)
  INSERT dbo.SRoleRight (RoleID, ViewID, RightID, Value, GroupID) VALUES (@role8, @viewid, @right8, @value8, @g8)
IF (@cnt > 8) AND NOT EXISTS (SELECT * FROM dbo.SRoleRight WHERE RoleID=@role9 AND ViewID=@viewid AND RightID=@right9)
  INSERT dbo.SRoleRight (RoleID, ViewID, RightID, Value, GroupID) VALUES (@role9, @viewid, @right9, @value9, @g9)
IF (@cnt > 9) AND NOT EXISTS (SELECT * FROM dbo.SRoleRight WHERE RoleID=@role10 AND ViewID=@viewid AND RightID=@right10)
  INSERT dbo.SRoleRight (RoleID, ViewID, RightID, Value, GroupID) VALUES (@role10, @viewid, @right10, @value10, @g10)
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


