IF OBJECT_ID ( 'dbo.CC_EventMsg', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_EventMsg]
GO


CREATE PROCEDURE [dbo].[CC_EventMsg] @EventID int = null,@ShortorLong int = 0
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_EventMsg', @pidx output, @stime output


IF (@EventID is null)
BEGIN
exec master..nqp_sp_error @pidx
RAISERROR('CC_EventMsg: Eventid cannot be  NULL.',18,-1)
RETURN -1
END

IF (@ShortorLong is null)
BEGIN

SELECT @ShortorLong = 0 
END

IF (@ShortorLong = 0)
BEGIN
SELECT AgentMsgshort FROM dbo.EventDetail WHERE EventID = @EventID
END
ELSE
BEGIN
SELECT AgentMsglong FROM dbo.EventDetail WHERE EventID = @EventID
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


