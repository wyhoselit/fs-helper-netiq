IF OBJECT_ID ( 'dbo.GetUserSpecificViewsAndRights', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetUserSpecificViewsAndRights]
GO


CREATE PROCEDURE [dbo].[GetUserSpecificViewsAndRights]
WITH ENCRYPTION
AS
DECLARE @username VARCHAR(128), @rc int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'GetUserSpecificViewsAndRights', @pidx output, @stime output
SELECT  @username = USER_NAME()


BEGIN
  exec @rc = dbo.nqListUserRole
  IF (@rc <> 0)
  BEGIN
	exec master..nqp_sp_error @pidx
    RAISERROR('GetUserSpecificViewsAndRights: nqListUserRole err, user %s',18,-1, @username)
    RETURN -1
  END
END

SELECT 	Min(B.SpecificViews) SpecificViews, Min(B.Rights) Rights
  FROM 	dbo.SUserRole A, dbo.SRole B 
 WHERE 	A.RoleID = B.RoleID
   AND 	A.UserName = @username 
IF (@@ERROR<>0)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('GetUserSpecificViewsAndRights: failed to retrieve specifc views rights for user %s',18,-1, @username)
  RETURN -1
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


