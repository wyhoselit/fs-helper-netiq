IF OBJECT_ID ( 'dbo.Archive_Event', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Archive_Event]
GO


CREATE PROCEDURE [dbo].[Archive_Event]
WITH ENCRYPTION
AS
DECLARE @rc int
DECLARE @stime int, @pidx int

exec master..nqp_sp_try 'Archive_Event', @pidx output, @stime output

EXEC @rc = dbo.MoveArchiveEvent NULL, 6, 0
IF (@rc <> 0)
BEGIN
  RAISERROR('Archive_Event: MoveArchiveEvent failed',18,-1)
  exec master..nqp_sp_error @pidx
  RETURN -1
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


