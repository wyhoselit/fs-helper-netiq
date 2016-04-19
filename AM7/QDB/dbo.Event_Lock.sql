IF OBJECT_ID ( 'dbo.Event_Lock', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Event_Lock]
GO


CREATE PROCEDURE [dbo].[Event_Lock]
WITH ENCRYPTION
AS
DECLARE @dummy int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'Event_Lock', @pidx output, @stime output

SELECT @dummy=1 FROM dbo.Event(TABLOCKX),dbo.Object(TABLOCKX) 
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


