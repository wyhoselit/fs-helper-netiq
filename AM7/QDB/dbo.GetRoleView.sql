IF OBJECT_ID ( 'dbo.GetRoleView', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetRoleView]
GO


CREATE PROCEDURE [dbo].[GetRoleView]
	@roleid int
WITH ENCRYPTION
AS
IF NOT EXISTS (SELECT * FROM dbo.SRole WHERE RoleID=@roleid)
BEGIN
  RAISERROR('GetRoleView: invalid roleid %d', 18, -1, @roleid)
  RETURN -1
END
SELECT R.ViewID, V.Name
  FROM dbo.SRoleView R, dbo.Views V
  WHERE R.RoleID=@roleid AND R.ViewID=V.ViewID
IF (@@ERROR<>0)
BEGIN
  RAISERROR('GetRoleView: failed to get views of roleid %d', 18, -1, @roleid)
  RETURN -1
END
RETURN 0


GO


