IF OBJECT_ID ( 'dbo.UpdateUser', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateUser]
GO


CREATE PROCEDURE [dbo].[UpdateUser]
	@username varchar(128),
	@roleid int,
    @status int
WITH ENCRYPTION
AS
DECLARE @mode varchar(128), @sqlmode int
EXEC dbo.getsqlmode @mode out
SELECT @sqlmode = CASE @mode WHEN 'integrated' THEN 1
							 WHEN 'mixed' THEN 2
							 ELSE 0
					END

SELECT @roleid=RoleID FROM dbo.SRole WHERE RoleID=@roleid
IF (@@rowcount <>1)
BEGIN
    RAISERROR('UpdateUser: failed to find a role with roleid %d', 18, -1, @roleid)
    RETURN -1018
END

UPDATE dbo.SUser SET Status = @status, SQLMode = @sqlmode, RoleID = @roleid WHERE UserName = @username
IF (@@ERROR <> 0)
BEGIN
  RAISERROR('UpdateUser: failed to update SUser, username %s, roleid %d, status %d', 18, -1, @username,@roleid,@status)
  RETURN -1
END

UPDATE dbo.SUserRole Set RoleID = @roleid WHERE UserName = @username
IF (@@ERROR <> 0)
BEGIN
  RAISERROR('UpdateUser: failed to update SUserRole, username %s, roleid %d, status %d', 18, -1, @username,@roleid,@status)
  RETURN -1
END
RETURN 0


GO


