IF OBJECT_ID ( 'dbo.FetchEventDetailAction', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchEventDetailAction]
GO


CREATE PROCEDURE [dbo].[FetchEventDetailAction]
	@eventid int
WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int
exec master..nqp_sp_try 'FetchEventDetailAction', @pidx output, @stime output

SELECT  AKPName, ActionMsg, Status, ActionStartTime, ActionEndTime
	FROM dbo.EventDetailAction
	WHERE EventID=@eventid 
IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RETURN -1
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


