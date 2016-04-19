IF OBJECT_ID ( 'dbo.JobObject_dtr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[JobObject_dtr]
GO


CREATE TRIGGER [dbo].[JobObject_dtr] ON dbo.JobObject 
WITH ENCRYPTION
FOR DELETE 
AS
IF (@@ROWCOUNT=0) RETURN
DECLARE @mt int, @stime int, @pidx int
exec master..nqp_dtrig_try 'JobObject', @pidx output, @stime output
EXEC master..nq_time @mt output
UPDATE dbo.modtime
  SET del=CASE WHEN @mt>del THEN @mt ELSE del END
  WHERE tabid=12 
exec master..nqp_dtrig_done @pidx, @stime


GO


