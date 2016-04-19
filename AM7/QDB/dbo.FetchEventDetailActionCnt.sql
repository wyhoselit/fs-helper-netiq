IF OBJECT_ID ( 'dbo.FetchEventDetailActionCnt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchEventDetailActionCnt]
GO


CREATE PROCEDURE [dbo].[FetchEventDetailActionCnt]
	@eventid int
WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int, @rc int
exec master..nqp_sp_try 'FetchEventDetailActionCnt', @pidx output, @stime output

SELECT @rc = COUNT(EventID)
	FROM dbo.EventDetailAction
	WHERE EventID=@eventid
IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RETURN -1
END

exec master..nqp_sp_done @pidx, @stime
RETURN @rc


GO


