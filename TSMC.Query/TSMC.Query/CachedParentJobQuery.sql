select 
--distinct " & szSortStatus & ",
 j.JobID, j.KSName, j.Status, 
 SUSER_SNAME(j.SubmitUserID) as UserName, 
 j.SubmitTime, j.PauseTime, j.ChildCount 
 
 from Job j, Job jj, JobObject o, ViewServerObject v 
 where jj.JobID=o.JobID 
 and o.RootSrvObjID=v.SrvObjID 
 and jj.ParentJobID=j.JobID 
 and j.Status&0x08000000=0 
 --and v.ViewID=" & nViewID

