IF OBJECT_ID ( 'dbo.UpdateRoleRightEx', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateRoleRightEx]
GO


CREATE PROCEDURE [dbo].[UpdateRoleRightEx]
	@roleid int,
	@rightid int,
        @value int,
        @groupid int
WITH ENCRYPTION
AS
SELECT @roleid=RoleID FROM dbo.SRoleRight WHERE RoleID=@roleid AND RightID = @rightid
IF (@@rowcount <>1)
BEGIN
  RAISERROR('UpdateRoleRight: failed to find a role right with roleid %d, rightid %d', 18, -1, @roleid, @rightid)
  RETURN -1018
END
ELSE
BEGIN
  UPDATE dbo.SRoleRight SET  Value = @value, GroupID = @groupid WHERE RoleID = @roleid AND RightID = @rightid
  IF (@@ERROR <> 0)
  BEGIN
     RAISERROR('UpdateRoleRight: failed to update a role right with roleid %d, rightid %d', 18, -1, @roleid, @rightid)
     RETURN -1
  END
END
RETURN 0


GO


