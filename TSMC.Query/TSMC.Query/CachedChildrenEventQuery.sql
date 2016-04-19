SELECT distinct E.Status, E.Status & 0x40000000 as EventCommentExists,
 JobID, EventID, MachineObjID, EventMsg, KPName, 
 LastOccurTime, MachineName, Severity, ParentEventID, Occurrence, 
 ChildComment 
 FROM dbo.Event E 
 WHERE E.Status & 0x80000000<>0x80000000
 -- and ParentEventID=" & ParentEventID
