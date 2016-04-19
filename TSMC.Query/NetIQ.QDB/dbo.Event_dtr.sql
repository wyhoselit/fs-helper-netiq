IF OBJECT_ID ( 'dbo.Event_dtr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[Event_dtr]
GO


CREATE TRIGGER [dbo].[Event_dtr] ON dbo.Event
WITH ENCRYPTION
FOR DELETE 
AS
IF (@@ROWCOUNT=0) RETURN
DECLARE @mt int
DECLARE @stime int, @pidx int
exec master..nqp_dtrig_try 'Event', @pidx output, @stime output
EXEC master..nq_time @mt output

UPDATE dbo.modtime
  SET del=CASE WHEN @mt>del THEN @mt ELSE del END
  WHERE tabid=2 


exec master..nqp_dtrig_done @pidx, @stime


GO


