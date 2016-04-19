IF OBJECT_ID ( 'dbo.QDW_UpdateEventReturn', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[QDW_UpdateEventReturn]
GO


CREATE PROCEDURE [dbo].[QDW_UpdateEventReturn]
WITH ENCRYPTION
AS

DECLARE @mt INT
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'QDW_UpdateEventReturn', @pidx output, @stime output
EXEC dbo.QDW_FetchEndModTime 'Event', @mt OUTPUT

UPDATE dbo.Event 
 SET QDW_Flag = 0 
  FROM dbo.Event
   WHERE ModificationTime <= @mt 
    AND QDW_Flag IS NULL
IF (@@ERROR <> 0)
BEGIN
  RAISERROR('QDW_UpdateEventReturn: failed',18,-1)
  exec master..nqp_sp_error @pidx
  RETURN -1 
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


