select * from 
(
	select
	dh.interval
	, LASTDIFF =  datediff(s, dateadd(second, dh.modificationTime, {d '1970-01-01'}), getdate())
	, LastTime =  dateadd(second, d.Time, {d '1970-01-01'}) 
	, dh.MachineName
	, dh.Legend
	, dh.lastval
	, ROW_NUMBER() OVER( PARTITION BY dh.dataid ORDER BY d.Time DESC) as rn
	 from dataheader dh 
	inner join job j on (j.jobid = dh.jobid and j.status & 0x1 > 0 and j.parentjobid is not null )
	left join
	   data d ON
	   d.dataid = dh.dataid 
	    
	
) q

where  rn =1