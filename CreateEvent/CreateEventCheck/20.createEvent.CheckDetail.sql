Declare @CheckDate  nvarchar(30) = '03/22/2018';
Declare @jobID  int = 20;


SELECT  EventID, EventMsg, ([Modificationtime]- [LastOccurTime]) as Diff_sec,   DATEADD(second,[LastOccurTime], CAST('1970-01-01 08:00:00' AS datetime))  As LastTime,[LastOccurTime],DATEADD(second,[Modificationtime], CAST('1970-01-01 08:00:00' AS datetime))  As ModTime,[Modificationtime]
  FROM [QDB].[dbo].[Event] WITH (NOLOCK)
    where 
	ParentEventID is not null 
	and JobID = @jobID
	--and KPName like '%PICRD_NSMLog%'
	and (
		EventMsg like CONCAT('%',@CheckDate ,'%')
		
	 )
	order by EventMsg desc

/*
select * 
  FROM [QDB].[dbo].[Event]
    where 
	ParentEventID is not null 
	and JobID = 777
	order by eventid desc

select * from qdb.dbo.EventDetail where EventID in (select EventID
  FROM [QDB].[dbo].[Event]
    where 
	ParentEventID is not null 
	and JobID = 777)

	*/