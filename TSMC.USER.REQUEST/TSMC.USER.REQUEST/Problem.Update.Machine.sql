declare @times int -- 可接受未回報次數 
declare @top int -- 每台機器列出 jobs 筆數
select @times =5	
	  ,@top = 1

/*
 * Known Bugs:
-- 如果Jobs 本來有收集資料，再設定不收集的話。會被誤判成資料有問題。
*/

declare @timeOffset int
select @timeOffset = datediff(s, getutcdate(), getdate())

;with Result as 
(
select
	dh.MachineName
	, LastTime =  dateadd(second, (d.Time + @timeOffset)  , {d '1970-01-01'}) 
	, j.jobid
	, j.ksname
	--, JobRunAt = dateadd(second, (j.LastRunTime + @timeOffset)  , {d '1970-01-01'}) 
	, Jobmodificationtime =  dateadd(second, (j.modificationTime + @timeOffset)  , {d '1970-01-01'}) 
	, dh.interval
	, d.LASTDIFF
	, dh.Legend
	, d.value
	,ROW_NUMBER() over (partition by machineName order by d.Time) as RN
	 from dataheader dh 
	inner join job j on (j.jobid = dh.jobid and j.status & 0x1 > 0 and j.parentjobid is not null )
	outer APPLY
	(
		select TOP 1 d.Time,d.Value, LASTDIFF =  datediff(s, dateadd(second, d.Time, {d '1970-01-01'}),GETUTCDATE())
	   FROM data d 
	   where 
	   d.dataid = dh.dataid 
	   order BY d.Time DESC
	)d

	where 
	( d.LASTDIFF > (interval* @times) 
		or @times = 0
	)
	
)
select * from Result where (rn <= @top or @top = 0	)
order by machineName 