IF OBJECT_ID ( 'dbo.CreateEvent_Lock', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateEvent_Lock]
GO






CREATE PROCEDURE [dbo].[CreateEvent_Lock]
WITH ENCRYPTION
AS
DECLARE @dummy int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CreateEvent_Lock', @pidx output, @stime output
  
exec master..nqp_sp_done @pidx, @stime


GO


