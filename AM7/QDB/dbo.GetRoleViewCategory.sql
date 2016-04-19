IF OBJECT_ID ( 'dbo.GetRoleViewCategory', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetRoleViewCategory]
GO


CREATE PROCEDURE [dbo].[GetRoleViewCategory]
    @roleid int,
	@viewid int,
	@viewcat int output
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'GetRoleViewCategory', @pidx output, @stime output
SELECT @viewcat = ViewCategory 
 FROM dbo.SRoleView (NOLOCK) 
  WHERE RoleID = @roleid
   AND ViewID = @viewid 
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('GetRoleViewCategory: invalid viewid %d and roleid %d',18,-1,@viewid, @roleid)
  RETURN -1 
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


