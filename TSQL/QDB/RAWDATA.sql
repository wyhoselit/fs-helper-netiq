DECLARE @mask int
DECLARE @stime int, @pidx int
SELECT @mask = 0xFF

DECLARE @DisplayLegend nvarchar(100);


select Legend,DisplayLegend = dbo.[FSDB_Replace_ALL](Legend,'PingMachine ,(,)',',') ,
  datediff(s,'1970-01-01 8:0:0', GetDate() ) - dh.ModificationTime , dh.modificationTime,  dh.Status,  j.Status, j.Status&0xFF,J.Status&0x08000000, * FROM DATAHEADER dh
		JOIN object o on 
			o.objid = dh.MCMachineObjID  
			JOIN [Job] j on
			j.JobID = dh.JobID
		Where Legend like 'Ping%'

select Legend,DisplayLegend = dbo.[FSDB_Replace_ALL](Legend,'PingMachine ,(,),Ldsk: , AVAIL^^MB, USED^^%',',') ,
  datediff(s,'1970-01-01 8:0:0', GetDate() ) - dh.ModificationTime , dh.modificationTime,  dh.Status,  j.Status, j.Status&0xFF,J.Status&0x08000000, * FROM DATAHEADER dh
		JOIN object o on 
			o.objid = dh.MCMachineObjID  
			JOIN [Job] j on
			j.JobID = dh.JobID
		Where Legend like 'ldsk%USED^^[%]'


select Jobid, ksname,status,j.Status&0xFF from job j
Group by Jobid, ksname,status