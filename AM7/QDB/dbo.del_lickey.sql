IF OBJECT_ID ( 'dbo.del_lickey', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[del_lickey]
GO


CREATE PROCEDURE [dbo].[del_lickey]
	@lid int
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int

exec master..nqp_sp_try 'del_lickey', @pidx output, @stime output

DELETE dbo.licensekey WHERE lid=@lid
IF (@@ERROR<>0)
BEGIN
   exec master..nqp_sp_error @pidx
   RAISERROR('del_lickey: failed to delete lid %d',18,-1,@lid)
   RETURN -1 
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


