IF OBJECT_ID ( 'dbo.GetEventListInSecByViewID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetEventListInSecByViewID]
GO




CREATE PROCEDURE [dbo].[GetEventListInSecByViewID]
	@viewid int ,
	@insecs int 
WITH ENCRYPTION
AS
DECLARE @rc int, @now int
DECLARE @c1min int, @c2max int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'GetEventListInSecByViewID', @pidx output, @stime output
EXEC master..nq_now @now out

EXEC @rc = dbo.GetGlobalPref  5, @c1min output
EXEC @rc = dbo.GetGlobalPref  8, @c2max output

SELECT E.EventID, E.Severity from dbo.ViewServerObject V (NOLOCK), dbo.Event E (NOLOCK)  where V.ViewID = @viewid AND V.SrvObjID = E.RootSrvObjID 
AND (E.Severity BETWEEN @c1min AND @c2max) AND (@now-E.ModificationTime>@insecs)
IF (@@ERROR<>0)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('GetEventListInSecByViewID: failed to select event-list for viewid: %d',18,-1, @viewid)
  RETURN -1
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


