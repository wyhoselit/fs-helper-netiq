IF OBJECT_ID ( 'dbo.GetUserInfo2', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetUserInfo2]
GO


CREATE PROCEDURE [dbo].[GetUserInfo2]
WITH ENCRYPTION
AS


DECLARE @username VARCHAR(128), @rc int
SELECT 	@username = USER_NAME()


BEGIN
  exec @rc = dbo.nqListUserRole
  IF (@rc <> 0)
  BEGIN
    RAISERROR('GetUserInfo2: nqListUserRole err. username %s',18,-1, @username)
	RETURN -1
  END
END

SELECT 	Min(A.RoleID) RoleID, Max(A.Status) Status 
  FROM 	dbo.SUser A, dbo.SUserRole B
  WHERE 	B.UserName = @username 
  AND	    A.RoleID = B.RoleID

RETURN 0


GO


