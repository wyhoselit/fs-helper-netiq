IF OBJECT_ID ( 'dbo.IncPtCount', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[IncPtCount]
GO


CREATE PROCEDURE [dbo].[IncPtCount]
	@dataid int,
	@increment int
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'IncPtCount', @pidx output, @stime output

UPDATE dbo.DataHeader
  SET PtCount = CASE WHEN PtCount+@increment >= 0 THEN PtCount+@increment ELSE 0 END
  WHERE DataID = @dataid
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('IncPtCount: failed to update DataHeader.PtCount or invalid dataid %d by %d', 18,-1,@dataid,@increment)
  RETURN -1
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


