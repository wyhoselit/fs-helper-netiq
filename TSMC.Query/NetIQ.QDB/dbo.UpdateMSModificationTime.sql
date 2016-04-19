IF OBJECT_ID ( 'dbo.UpdateMSModificationTime', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateMSModificationTime]
GO


CREATE PROCEDURE [dbo].[UpdateMSModificationTime]
	@ms_uuid varbinary(255)
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int, @mt int
exec master..nqp_sp_try 'UpdateMSModificationTime', @pidx output, @stime output
exec master..nq_time @mt out
UPDATE dbo.MSStatus
 SET ModificationTime = @mt
  WHERE UUID = @ms_uuid
IF (@@ERROR <>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('UpdateMSModificationTime: failed to update MSStatus',18,-1)
	RETURN -1
END
exec master..nqp_sp_done @pidx, @stime 
RETURN 0


GO


