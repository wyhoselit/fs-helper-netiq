IF OBJECT_ID ( 'dbo.GetUserRight', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetUserRight]
GO


CREATE PROCEDURE [dbo].[GetUserRight]
	@username varchar(128) = NULL
WITH ENCRYPTION
AS
DECLARE @rc int
IF (@username IS NULL OR @username = 'currentuser')
BEGIN
	
	SELECT  @username = USER_NAME()
END


BEGIN
  exec @rc = dbo.nqListUserRole @username
  IF (@rc <> 0)
  BEGIN
    RAISERROR('GetUserRight: nqListUserRole err, user %s',18,-1, @username)
    RETURN -1
  END
END

SELECT 	A.RightID, Max(A.Value) Value
  FROM 	dbo.SRoleRight A, dbo.SUserRole B
 WHERE 	A.RoleID = B.RoleID
   AND 	B.UserName = @username
 GROUP	BY A.RightID
IF (@@ERROR<>0)
BEGIN
  RAISERROR('GetUserRight: failed to retrieve rights for user %s',18,-1, @username)
  RETURN -1
END
RETURN 0


GO


