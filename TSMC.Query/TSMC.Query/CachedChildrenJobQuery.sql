select 
--distinct " & szSortStatus & ", 
j.JobID, j.KSName, j.Status, 
UserName=SUSER_SNAME(j.SubmitUserID), 
j.SubmitTime, j.PauseTime, e.EventID, o.Name 
from dbo.Job j 
left outer join dbo.Event e on j.JobID=e.JobID,
 Object o, ViewServerObject v 
 
 WHERE j.MachineObjID=v.MachObjID 
 and o.ObjID=j.MachineObjID 
 and e.ParentEventID IS NULL 
 and j.Status&0x08000000=0 
 --and v.ViewID=" & nViewID & " 
 --and j.ParentJobID=" & nParentJobID 