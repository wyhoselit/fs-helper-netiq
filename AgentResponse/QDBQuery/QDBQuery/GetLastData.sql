select j.JobID
	,dateadd(s,j.LastRunTime,'1970-01-01 8:0:0') as LastRunTime
	,j.Status
	,JobStatus = Case
				When (j.Status & 0x1 > 0)  Then 'Running'
				When  (j.Status & 0x2 > 0 OR j.Status & 0x8 > 0 OR j.Status & 0x20 > 0 OR j.Status & 0x100 > 0)  Then 'Pending'
				WHen (j.Status & 0x4 > 0 OR j.Status & 0x40 > 0)  Then 'Stopped'
				When (j.Status & 0x10 > 0)  Then 'Closed'
				WHen (j.Status & 0x80 > 0)  then 'Error'
				Else 'Unkown'
			End
	,MachineName
	,Legend
	, KPName as JobName
	, LastVal
	,dateadd(s,dh.ModificationTime,'1970-01-01 8:0:0') as LastUpDate
	,(DATEDIFF(s, '19700101 8:0:0', GETDATE()) - dh.ModificationTime)/60 as LostTimeMin 
	,LastDataUpdate = dateadd(s, (select top 1 Time From data where dataid = dh.DataID)	,'1970-01-01 8:0:0') 	
	,(DATEDIFF(s, '19700101 8:0:0', GETDATE()) - (select top 1 Time From data where dataid = dh.DataID))/60 as LostTimeMin 

                from [DataHeader] dh 
				join Job j on j.JobID = dh.JobID 

/*
//            if (Session("joblist_running")) Then		
        //    szStatusFilter = szStatusFilter & "OR (j.Status & 0x1 > 0) "
        //End if 
        //if (Session("joblist_pending")) Then		
        //    szStatusFilter = szStatusFilter & "OR (j.Status & 0x2 > 0 OR j.Status & 0x8 > 0 OR j.Status & 0x20 > 0 OR j.Status & 0x100 > 0) "
        //End if
        //if (Session("joblist_stopped")) Then	
        //    szStatusFilter = szStatusFilter & "OR (j.Status & 0x4 > 0 OR j.Status & 0x40 > 0) "
        //End if
        //if (Session("joblist_closed")) Then		
        //    szStatusFilter = szStatusFilter & "OR (j.Status & 0x10 > 0) "
        //End if	
        //if (Session("joblist_error")) Then		
        //    szStatusFilter = szStatusFilter & "OR (j.Status & 0x80 > 0) "
        //End if
        //szStatusFilter = szStatusFilter & ")"
		*/