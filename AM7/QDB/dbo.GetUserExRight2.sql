IF OBJECT_ID ( 'dbo.GetUserExRight2', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetUserExRight2]
GO


CREATE PROCEDURE [dbo].[GetUserExRight2]
WITH ENCRYPTION
AS
DECLARE @username VARCHAR(128), @rc int
SELECT 	@username = USER_NAME()


BEGIN
  exec @rc = dbo.nqListUserRole
  IF (@rc <> 0)
  BEGIN
    RAISERROR('GetUserExRight2: nqListUserRole err, user %s',18,-1, @username)
    RETURN -1
  END
END

SELECT 	DISTINCT B.RoleID, B.MachineObjID, C.Name, B.RightID 
  FROM 	dbo.SUserRole A, dbo.SExRight B, dbo.Object C 
  WHERE 	A.RoleID = B.RoleID
  AND 	C.ObjID = B.MachineObjID
  AND	    A.UserName = @username
IF (@@ERROR<>0)
BEGIN
  RAISERROR('GetUserExRight2: failed to retrieve exright for user %s',18,-1, @username)
  RETURN -1
END
RETURN 0


GO


