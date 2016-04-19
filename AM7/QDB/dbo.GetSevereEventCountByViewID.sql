IF OBJECT_ID ( 'dbo.GetSevereEventCountByViewID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetSevereEventCountByViewID]
GO


CREATE PROCEDURE [dbo].[GetSevereEventCountByViewID]
	@viewid int 
WITH ENCRYPTION
AS
DECLARE @severe_max_val int, @stime int, @pidx int
exec master..nqp_sp_try 'GetSevereEventCountByViewID', @pidx output, @stime output

SELECT @severe_max_val = val FROM dbo.GlobalPref WHERE name='GPREF_C1SEVERITY_MAX'
SELECT 'SevereEventCount' = ISNULL(SUM(pse.SeverityCount), 0) FROM dbo.PortalSeverityEventSummary pse (NOLOCK), dbo.ViewServerObject v (NOLOCK)WHERE (v.ViewID= @viewid AND v.SrvObjID=pse.RootSrvObjID AND pse.SeverityLevel < @severe_max_val AND pse.SeverityCount>0)
IF (@@ERROR<>0)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('GetSevereEventCountByViewID: invalid viewid [%d]',18,-1,@viewid)
  RETURN -1
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


