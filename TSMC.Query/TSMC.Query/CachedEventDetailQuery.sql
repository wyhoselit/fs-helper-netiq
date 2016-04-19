Select e.EventID, e.ParentEventID, 
e.JobID, e.MachineName, e.Status, 
e.Severity, e.LastOccurTime, e.KPName, 
e.EventMsg, e.Occurrence, e.DepJobID, 
d.FirstOccurTime, d.TypeObjName, d.Comment, 
AgentMsg = 
Case WHEN AgentMsgshort IS NULL 
Then AgentMsglong 
ELSE AgentMsgshort 
end 

from Event e, EventDetail d 
where e.EventID=d.EventID 
--and e.EventID=" & nEventID
