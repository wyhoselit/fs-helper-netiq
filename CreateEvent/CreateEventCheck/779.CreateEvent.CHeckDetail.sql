Declare @CheckDate  nvarchar(30) = '03/19/2018 11:';
Declare @jobID  int = 779;

select   DATEADD(second,[LastOccurTime], CAST('1970-01-01 08:00:00' AS datetime))  As LastTime   , * 
  FROM [QDB].[dbo].[Event] WITH (NOLOCK)
    where 
	ParentEventID is not null 
	and JobID = @jobID
	order by eventid desc
	
/*
select * from qdb.dbo.EventDetail WITH (NOLOCK) where EventID in (select EventID
  FROM [QDB].[dbo].[Event] WITH (NOLOCK)
    where 
	ParentEventID is not null 
	and JobID = @jobID)


	
select  DATEADD(second,max([LastOccurTime]), CAST('1970-01-01 08:00:00' AS datetime))  As LastTime   
  FROM [QDB].[dbo].[Event] WITH (NOLOCK);

select top 5  DATEADD(second,[LastOccurTime], CAST('1970-01-01 08:00:00' AS datetime))  As LastTime, *   
  FROM [QDB].[dbo].[Event] WITH (NOLOCK)
  order by EventID desc;

*/
/*

SELECT  EventID, EventMsg, DATEADD(second,[LastOccurTime], CAST('1970-01-01 08:00:00' AS datetime))  As LastTime,[LastOccurTime]
  FROM [QDB].[dbo].[Event]
    where 
	ParentEventID is not null 
	and JobID = 777
	--and KPName like '%PICRD_NSMLog%'
	and (
		EventMsg like '%03/18/2018 07:%'
		
	 )
	order by EventMsg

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