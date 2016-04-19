IF OBJECT_ID ( 'dbo.Data_dtr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[Data_dtr]
GO


CREATE TRIGGER [dbo].[Data_dtr] ON dbo.Data 
WITH ENCRYPTION
FOR DELETE 
AS
IF (@@ROWCOUNT=0) RETURN
DECLARE @mt int
DECLARE @stime int, @pidx int
EXEC master..nq_time @mt output
exec master..nqp_dtrig_try 'Data', @pidx output, @stime output
UPDATE dbo.modtime
  SET del=CASE WHEN @mt>del THEN @mt ELSE del END
  WHERE tabid=5 
exec master..nqp_dtrig_done @pidx, @stime


GO


