IF OBJECT_ID ( 'dbo.SetRoleView', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[SetRoleView]
GO


CREATE PROCEDURE [dbo].[SetRoleView]
	@cnt int,
	@viewcat int,
	@r1 int, @v1 int,
	@r2 int, @v2 int,
	@r3 int, @v3 int,
	@r4 int, @v4 int,
	@r5 int, @v5 int,
	@r6 int, @v6 int,
	@r7 int, @v7 int,
	@r8 int, @v8 int,
	@r9 int, @v9 int,
	@r10 int, @v10 int
WITH ENCRYPTION
AS
IF (@cnt < 1 OR @cnt > 10) RETURN -1
IF NOT EXISTS (SELECT * FROM dbo.SRoleView WHERE RoleID=@r1 AND ViewID=@v1)
BEGIN
  INSERT dbo.SRoleView (RoleID, ViewID, ViewCategory) VALUES (@r1, @v1, @viewcat)
  IF (@@ERROR<>0) RETURN -1
END
ELSE
BEGIN
  UPDATE dbo.SRoleView SET ViewCategory=@viewcat WHERE RoleID=@r1 AND ViewID=@v1
  IF (@@ERROR<>0) RETURN -1
END

IF (@cnt > 1) AND NOT EXISTS (SELECT * FROM dbo.SRoleView WHERE RoleID=@r2 AND ViewID=@v2)
BEGIN
  INSERT dbo.SRoleView (RoleID, ViewID, ViewCategory) VALUES (@r2, @v2, @viewcat)
  IF (@@ERROR<>0) RETURN -1
END
ELSE
BEGIN
  UPDATE dbo.SRoleView SET ViewCategory=@viewcat WHERE RoleID=@r2 AND ViewID=@v2
  IF (@@ERROR<>0) RETURN -1
END

IF (@cnt > 2) AND NOT EXISTS (SELECT * FROM dbo.SRoleView WHERE RoleID=@r3 AND ViewID=@v3)
BEGIN
  INSERT dbo.SRoleView (RoleID, ViewID, ViewCategory) VALUES (@r3, @v3, @viewcat)
  IF (@@ERROR<>0) RETURN -1
END
ELSE
BEGIN
  UPDATE dbo.SRoleView SET ViewCategory=@viewcat WHERE RoleID=@r3 AND ViewID=@v3
  IF (@@ERROR<>0) RETURN -1
END

IF (@cnt > 3) AND NOT EXISTS (SELECT * FROM dbo.SRoleView WHERE RoleID=@r4 AND ViewID=@v4)
BEGIN
  INSERT dbo.SRoleView (RoleID, ViewID, ViewCategory) VALUES (@r4, @v4, @viewcat)
  IF (@@ERROR<>0) RETURN -1
END
ELSE
BEGIN
  UPDATE dbo.SRoleView SET ViewCategory=@viewcat WHERE RoleID=@r4 AND ViewID=@v4
  IF (@@ERROR<>0) RETURN -1
END

IF (@cnt > 4) AND NOT EXISTS (SELECT * FROM dbo.SRoleView WHERE RoleID=@r5 AND ViewID=@v5)
BEGIN
  INSERT dbo.SRoleView (RoleID, ViewID, ViewCategory) VALUES (@r5, @v5, @viewcat)
  IF (@@ERROR<>0) RETURN -1
END
ELSE
BEGIN
  UPDATE dbo.SRoleView SET ViewCategory=@viewcat WHERE RoleID=@r5 AND ViewID=@v5
  IF (@@ERROR<>0) RETURN -1
END

IF (@cnt > 5) AND NOT EXISTS (SELECT * FROM dbo.SRoleView WHERE RoleID=@r6 AND ViewID=@v6)
BEGIN
  INSERT dbo.SRoleView (RoleID, ViewID, ViewCategory) VALUES (@r6, @v6, @viewcat)
  IF (@@ERROR<>0) RETURN -1
END
ELSE
BEGIN
  UPDATE dbo.SRoleView SET ViewCategory=@viewcat WHERE RoleID=@r6 AND ViewID=@v6
  IF (@@ERROR<>0) RETURN -1
END

IF (@cnt > 6) AND NOT EXISTS (SELECT * FROM dbo.SRoleView WHERE RoleID=@r7 AND ViewID=@v7)
BEGIN
  INSERT dbo.SRoleView (RoleID, ViewID, ViewCategory) VALUES (@r7, @v7, @viewcat)
  IF (@@ERROR<>0) RETURN -1
END
ELSE
BEGIN
  UPDATE dbo.SRoleView SET ViewCategory=@viewcat WHERE RoleID=@r7 AND ViewID=@v7
  IF (@@ERROR<>0) RETURN -1
END

IF (@cnt > 7) AND NOT EXISTS (SELECT * FROM dbo.SRoleView WHERE RoleID=@r8 AND ViewID=@v8)
BEGIN
  INSERT dbo.SRoleView (RoleID, ViewID, ViewCategory) VALUES (@r8, @v8, @viewcat)
  IF (@@ERROR<>0) RETURN -1
END
ELSE
BEGIN
  UPDATE dbo.SRoleView SET ViewCategory=@viewcat WHERE RoleID=@r8 AND ViewID=@v8
  IF (@@ERROR<>0) RETURN -1
END

IF (@cnt > 8) AND NOT EXISTS (SELECT * FROM dbo.SRoleView WHERE RoleID=@r9 AND ViewID=@v9)
BEGIN
  INSERT dbo.SRoleView (RoleID, ViewID, ViewCategory) VALUES (@r9, @v9, @viewcat)
  IF (@@ERROR<>0) RETURN -1
END
ELSE
BEGIN
  UPDATE dbo.SRoleView SET ViewCategory=@viewcat WHERE RoleID=@r9 AND ViewID=@v9
  IF (@@ERROR<>0) RETURN -1
END

IF (@cnt > 9) AND NOT EXISTS (SELECT * FROM dbo.SRoleView WHERE RoleID=@r10 AND ViewID=@v10)
BEGIN
  INSERT dbo.SRoleView (RoleID, ViewID, ViewCategory) VALUES (@r10, @v10, @viewcat)
  IF (@@ERROR<>0) RETURN -1
END
ELSE
BEGIN
  UPDATE dbo.SRoleView SET ViewCategory=@viewcat WHERE RoleID=@r10 AND ViewID=@v10
  IF (@@ERROR<>0) RETURN -1
END

RETURN 0


GO


