IF OBJECT_ID ( 'dbo.DeleteData', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteData]
GO


CREATE PROCEDURE [dbo].[DeleteData]
	@dataid int
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'DeleteData', @pidx output, @stime output

DELETE dbo.Data WHERE DataID=@dataid
IF (@@ERROR <> 0)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('DeleteData: error removing dataid %d',18,-1,@dataid)
  RETURN -1
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


