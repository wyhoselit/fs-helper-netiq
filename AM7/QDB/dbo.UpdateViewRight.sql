IF OBJECT_ID ( 'dbo.UpdateViewRight', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateViewRight]
GO


CREATE PROCEDURE [dbo].[UpdateViewRight]
	@roleid int,
	@rightid int,
    @viewid int,
    @value int,
    @groupid int
WITH ENCRYPTION
AS
DECLARE @status varchar(20), @rc int, @username varchar(128)
IF @viewid <> -1 
BEGIN
  SELECT @roleid=RoleID FROM dbo.SRoleRight WHERE RoleID=@roleid AND ViewID = @viewid AND RightID = @rightid
  IF (@@rowcount <>1)
  BEGIN
    RAISERROR('UpdateViewRight: failed to find a role right with roleid %d, viewid %d, rightid %d', 18, -1, @roleid, @viewid, @rightid)
    RETURN -1018
  END
  ELSE
  BEGIN
    UPDATE dbo.SRoleRight SET  Value = @value, GroupID = @groupid WHERE RoleID = @roleid AND ViewID = @viewid AND RightID = @rightid
    IF (@@ERROR <> 0)
    BEGIN
      RAISERROR('UpdateViewRight: failed to update a role right with roleid %d, viewid %d, rightid %d', 18, -1, @roleid, @viewid, @rightid)
      RETURN -1
    END
  END
END
ELSE 
BEGIN
  UPDATE dbo.SRoleRight SET  Value = @value, GroupID = @groupid WHERE RoleID = @roleid AND RightID = @rightid AND ViewID = -1
  IF (@@ERROR <> 0)
  BEGIN
     RAISERROR('UpdateViewRight: failed to update a role right with roleid %d, rightid %d', 18, -1, @roleid, @rightid)
     RETURN -1
  END

  
  UPDATE dbo.SRoleRight
	SET dbo.SRoleRight.Value = @value,
		dbo.SRoleRight.GroupID = @groupid
	FROM dbo.SRoleView V
	WHERE dbo.SRoleRight.RoleID = @roleid
	AND dbo.SRoleRight.RightID = @rightid
	AND dbo.SRoleRight.ViewID = V.ViewID
	AND V.RoleID = @roleid
	AND V.ViewCategory = 0
	AND V.ViewID <> -1
	AND dbo.SRoleRight.ViewID <> -1
  IF (@@ERROR <> 0)
  BEGIN
     RAISERROR('UpdateViewRight: failed to update all views with roleid %d, rightid %d', 18, -1, @roleid, @rightid)
     RETURN -1
  END

END
SELECT @status = CASE @value WHEN 1 THEN 'ON' ELSE 'OFF' END

DECLARE m_cur CURSOR FOR SELECT DISTINCT UserName FROM dbo.SUserRole WHERE RoleID = @roleid
OPEN m_cur
FETCH NEXT FROM m_cur INTO @username
WHILE (@@FETCH_STATUS = 0)
BEGIN
  exec @rc = dbo.GrantRevokeRight @username, @rightid, @status
  IF (@rc <> 0)
  BEGIN
       DEALLOCATE m_cur
       RAISERROR('UpdateViewRight: failed to execute GrantRevokeRight for rightid %d to user name %s', 18, -1, @rightid, @username)
       RETURN -1
  END
  FETCH NEXT FROM m_cur INTO @username
END
DEALLOCATE m_cur
RETURN 0


GO


