select 
COUNT(distinct(pse.RootSrvObjID)) as ComputersWithServerEvents 
from PortalSeverityEventSummary pse, 
GlobalPref g, 
ViewServerObject v 
where v.SrvObjID=pse.RootSrvObjID 
and pse.SeverityLevel<g.val 
and g.name='GPREF_C1SEVERITY_MAX' 
and pse.SeverityCount>0 
--and v.ViewID=" & nViewID


--GetComputersWithSevereEvtCnt --" & nViewID