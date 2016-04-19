IF OBJECT_ID ( 'dbo.GetComputersWithSevereEvtCnt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetComputersWithSevereEvtCnt]
GO


CREATE PROCEDURE [dbo].[GetComputersWithSevereEvtCnt]
	@viewid int 
WITH ENCRYPTION
AS
DECLARE @severe_max_val int, @stime int, @pidx int
exec master..nqp_sp_try 'GetComputersWithSevereEvtCnt', @pidx output, @stime output

SELECT @severe_max_val = val FROM dbo.GlobalPref WHERE name='GPREF_C1SEVERITY_MAX'
SELECT 'ComputersWithSevereEvents' = COUNT(distinct(pse.RootSrvObjID)) from dbo.PortalSeverityEventSummary pse (NOLOCK), dbo.ViewServerObject v (NOLOCK)WHERE (v.ViewID= @viewid AND v.SrvObjID=pse.RootSrvObjID AND pse.SeverityLevel < @severe_max_val AND pse.SeverityCount>0)
IF (@@ERROR<>0)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('GetComputersWithSevereEvtCnt: invalid viewid [%d]',18,-1,@viewid)
  RETURN -1
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


