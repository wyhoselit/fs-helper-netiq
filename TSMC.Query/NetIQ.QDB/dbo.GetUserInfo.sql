IF OBJECT_ID ( 'dbo.GetUserInfo', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetUserInfo]
GO


CREATE PROCEDURE [dbo].[GetUserInfo]
    @username varchar(128)
WITH ENCRYPTION
AS
DECLARE @n varchar(128)
EXEC dbo.nqListUserRole
SELECT @username = USER_NAME()


SELECT R.RoleID, 0 Status, '' LoginName, '' UserName, S.RoleName
  FROM dbo.SUserRole R, dbo.SRole S
  WHERE R.UserName = @username
  AND   R.RoleID = S.RoleID
RETURN 0


GO


