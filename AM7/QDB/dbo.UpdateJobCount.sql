IF OBJECT_ID ( 'dbo.UpdateJobCount', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateJobCount]
GO


CREATE PROCEDURE [dbo].[UpdateJobCount]
	@objid int,
	@amt int
WITH ENCRYPTION
AS
DECLARE @mt int
DECLARE @stime int, @pidx int
exec master..nq_time @mt output
exec master..nqp_sp_try 'UpdateJobCount', @pidx output, @stime output

UPDATE dbo.Object
  SET	
	JobCount=CASE WHEN (JobCount+(@amt)) >= 0 THEN JobCount+(@amt) ELSE 0 END
  WHERE ObjID=@objid AND Status&0x08000000=0

IF (@@ROWCOUNT <> 1 OR @@ERROR <> 0)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('UpdateJobCount: invalid or failed with objid %d', 18, -1, @objid)
  RETURN -1
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


