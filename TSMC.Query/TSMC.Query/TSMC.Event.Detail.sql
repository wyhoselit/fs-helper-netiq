select 
Status = 
CASE e.Status&3 
WHEN 0 THEN 'Open' 
WHEN 1 THEN 'Ack' 
WHEN 2 THEN 'Closed' 
END
,JobID, e.EventID, 
MachineObjID, 
EventMsg, KPName
,LastOccurTime =  dateadd(second, LastOccurTime, {d '1970-01-01'})
,ModificationTime =  dateadd(second, e.ModificationTime, {d '1970-01-01'})
,FirstOccurTime =  dateadd(second, ed.FirstOccurTime, {d '1970-01-01'})
,AckTime =  dateadd(second, ed.AckTime, {d '1970-01-01'})
,MachineName
,SeverityName = dbo.fnGetSeverity(Severity)
,Severity, ParentEventID, Occurrence
, ChildComment 

FROM 
dbo.Event e,dbo.EventDetail ed
WHERE  ed.Eventid = e.EventId
and parenteventid is not null
