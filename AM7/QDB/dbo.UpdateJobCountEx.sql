IF OBJECT_ID ( 'dbo.UpdateJobCountEx', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateJobCountEx]
GO


CREATE PROCEDURE [dbo].[UpdateJobCountEx]
	@jobid int,
	@amt int,
	@batch int = 0
WITH ENCRYPTION
AS
DECLARE @mt int
DECLARE @pidx int, @stime int
exec master..nq_time @mt output
exec master..nqp_sp_try 'UpdateJobCountEx', @pidx output, @stime output

UPDATE dbo.Object
  SET  
	JobCount=CASE WHEN (JobCount+(@amt))>=0 THEN JobCount+(@amt) ELSE 0 END
  FROM dbo.JobObject J
  WHERE J.JobID=@jobid AND J.TargetObjID=dbo.Object.ObjID AND dbo.Object.Status&0x08000000=0 AND J.Status&0x08000000=0
IF (@@ROWCOUNT=0 OR @@ERROR<>0)
BEGIN
  exec master..nqp_sp_error @pidx
  IF (@batch=0)
    RAISERROR('UpdateJobCountEx: failed with jobid %d', 18, -1, @jobid)
  RETURN -1
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


