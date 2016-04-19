IF OBJECT_ID ( 'dbo.GetUserView', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetUserView]
GO


CREATE PROCEDURE [dbo].[GetUserView]
WITH ENCRYPTION
AS
DECLARE @username VARCHAR(128), @rc int
SELECT  @username = USER_NAME()


BEGIN
  exec @rc = dbo.nqListUserRole
  IF (@rc <> 0)
  BEGIN
    RAISERROR('GetUserView: nqListUserRole err, user %s', 18, -1, @username)
    RETURN -1
  END
END

SELECT   DISTINCT A.ViewID, B.Name
FROM 	 dbo.SRoleView A, dbo.Views B, dbo.SUserRole C
WHERE    A.RoleID = C.RoleID 
AND 	 A.ViewID = B.ViewID
AND	     C.UserName = @username
IF (@@ERROR<>0)
BEGIN
  RAISERROR('GetUserView: failed to get views for user %s', 18, -1, @username)
  RETURN -1
END
RETURN 0


GO


