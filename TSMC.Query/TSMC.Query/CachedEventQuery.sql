SELECT 
distinct e.Status as RealStatus, 
JobID, EventID, MachineObjID, 
EventMsg, KPName, LastOccurTime, 
MachineName, 
Status = CASE e.Status&3 
WHEN 0 THEN 'Open' 
WHEN 1 THEN 'Ack' 
WHEN 2 THEN 'Closed' 
END, 
Severity, ParentEventID, Occurrence, 
ChildComment 
FROM dbo.Event E,dbo.ViewServerObject 
V WHERE 1=1 AND V.SrvObjID = E.RootSrvObjID 
and E.Status & 0x80000000<>0x80000000