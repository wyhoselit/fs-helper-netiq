IF OBJECT_ID ( 'dbo.fnGetRoleID', 'TF' ) IS NOT NULL
DROP FUNCTION [dbo].[fnGetRoleID]
GO


CREATE FUNCTION [dbo].[fnGetRoleID] ()
RETURNS @roles TABLE (RoleID int)
WITH ENCRYPTION
AS
BEGIN
	DECLARE @roleid int
	DECLARE @username varchar(255)
	SET @username = USER_NAME()
	SET @roleid = NULL
	SELECT @roleid = RoleID
		FROM dbo.SUser
		WHERE UserName = @username
	IF (@roleid IS NOT NULL)
	BEGIN
		INSERT @roles (RoleID)
		VALUES (@roleid)
	END
	ELSE
	BEGIN
		INSERT @roles (RoleID)
		SELECT DISTINCT RoleID
		FROM dbo.SUser
		WHERE ISNULL(IS_MEMBER(UserName),-1) = 1
	END
	RETURN 

END


GO


