IF OBJECT_ID ( 'dbo.CC_fnGetRoleID', 'TF' ) IS NOT NULL
DROP FUNCTION [dbo].[CC_fnGetRoleID]
GO




CREATE FUNCTION [dbo].[CC_fnGetRoleID]
(
   @userName    VARCHAR(81)
)
RETURNS @RoleTable TABLE (RoleID int)
WITH ENCRYPTION
AS
BEGIN
   IF (@userName = 'currentuser')
      SET @userName = USER_NAME()

   DECLARE @roleID int
   SET @roleID = NULL
   SELECT @roleID = RoleID FROM dbo.SUser WHERE UserName = @userName
   IF (@roleID IS NOT NULL)
      INSERT @RoleTable (RoleID) VALUES (@roleID)
   ELSE
      INSERT @RoleTable (RoleID)
         SELECT DISTINCT RoleID FROM dbo.SUser WHERE ISNULL(IS_MEMBER(UserName),-1) = 1
   RETURN
END


GO


