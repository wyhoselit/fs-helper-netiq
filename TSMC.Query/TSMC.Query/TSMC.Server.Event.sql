SELECT 

distinct e.Status as RealStatus, 
Status = 
CASE e.Status&3 
WHEN 0 THEN 'Open' 
WHEN 1 THEN 'Ack' 
WHEN 2 THEN 'Closed' 
END
,JobID, e.EventID
,ParentGroup = dbo.GetNameFromObjID( dbo.fnGetParentGroupObjID(MachineObjID,0))
,MachineName
,MachineObjID, 
EventMsg, KPName
,FirstOccurTime =  dateadd(second, ed.FirstOccurTime, {d '1970-01-01'})
,LastOccurTime =  dateadd(second, LastOccurTime, {d '1970-01-01'})
,AckTime =  dateadd(second, ed.AckTime, {d '1970-01-01'})
,ModificationTime =  dateadd(second, e.ModificationTime, {d '1970-01-01'})

, [SeverityName] = dbo.fnGetSeverity(Severity)

, Severity, ParentEventID, Occurrence
, ChildComment 
FROM 
dbo.Event e,dbo.EventDetail ed, dbo.ViewServerObject V 
WHERE V.SrvObjID = e.RootSrvObjID 
and ed.Eventid = e.EventId
and parenteventid is not  null
and viewid = 0
order by FirstOccurTime desc