Declare @CheckDate  nvarchar(30) = '03/18/2018 07:';
Declare @jobID  int = 777;


SELECT  EventID, EventMsg, DATEADD(second,[LastOccurTime], CAST('1970-01-01 08:00:00' AS datetime))  As LastTime,[LastOccurTime]
  FROM [QDB].[dbo].[Event] WITH (NOLOCK)
    where 
	ParentEventID is not null 
	and JobID = @jobID
	--and KPName like '%PICRD_NSMLog%'
	and (
		EventMsg like CONCAT('%',@CheckDate ,'%')
		
	 )
	order by EventMsg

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