SELECT 
distinct e.Status as RealStatus, 
JobID, EventID, MachineObjID, 
EventMsg, KPName, LastOccurTime, 
MachineName, 
V.ViewID,
Status = 
CASE e.Status&3 
WHEN 0 THEN 'Open' 
WHEN 1 THEN 'Ack' 
WHEN 2 THEN 'Closed' 
END
, Severity, ParentEventID, Occurrence
, ChildComment 
FROM 
dbo.Event e,dbo.ViewServerObject V 
WHERE V.SrvObjID = e.RootSrvObjID 
AND e.Status&0x80000000=0
 