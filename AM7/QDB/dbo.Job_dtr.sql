IF OBJECT_ID ( 'dbo.Job_dtr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[Job_dtr]
GO


CREATE TRIGGER [dbo].[Job_dtr] ON dbo.Job
WITH ENCRYPTION
FOR DELETE  
AS
IF (@@ROWCOUNT=0) RETURN
DECLARE @mt int
DECLARE @stime int, @pidx int
exec master..nqp_dtrig_try 'Job', @pidx output, @stime output
EXEC master..nq_time @mt output
UPDATE dbo.modtime
  SET del=CASE WHEN @mt>del THEN @mt ELSE del END  
  WHERE tabid=1 
exec master..nqp_dtrig_done @pidx, @stime


GO


