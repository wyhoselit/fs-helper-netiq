SELECT  EventID, EventMsg, DATEADD(second,[LastOccurTime], CAST('1970-01-01 08:00:00' AS datetime))  As LastTime,[LastOccurTime]
  FROM [QDB].[dbo].[Event]
    where 
	ParentEventID is not null 
	and JobID = 751
	--and KPName like '%PICRD_NSMLog%'
	and (
		EventMsg like '%03/16/2018 12:%'
		
	 )
	order by EventMsg



SELECT  EventID, EventMsg, DATEADD(second,[LastOccurTime], CAST('1970-01-01 08:00:00' AS datetime))  As LastTime,[LastOccurTime]
  FROM [QDB].[dbo].[Event]
    where 
	ParentEventID is not null 
	and JobID = 751
	--and KPName like '%PICRD_NSMLog%'
	and (
		EventMsg like '%03/16/2018 13:%'
		
	 )
	order by EventMsg



SELECT  EventID, EventMsg, DATEADD(second,[LastOccurTime], CAST('1970-01-01 08:00:00' AS datetime))  As LastTime,[LastOccurTime]
  FROM [QDB].[dbo].[Event]
    where 
	ParentEventID is not null 
	and JobID = 751
	--and KPName like '%PICRD_NSMLog%'
	and (
		EventMsg like '%03/16/2018 08:%'
		
	 )
	order by EventMsg


SELECT  EventID, EventMsg, DATEADD(second,[LastOccurTime], CAST('1970-01-01 08:00:00' AS datetime))  As LastTime,[LastOccurTime]
  FROM [QDB].[dbo].[Event]
    where 
	ParentEventID is not null 
	and JobID = 751
	--and KPName like '%PICRD_NSMLog%'
	and (
		EventMsg like '%03/16/2018 07:%'
		
	 )
	order by EventMsg


SELECT  EventID, EventMsg, DATEADD(second,[LastOccurTime], CAST('1970-01-01 08:00:00' AS datetime))  As LastTime,[LastOccurTime]
  FROM [QDB].[dbo].[Event]
    where 
	ParentEventID is not null 
	and JobID = 751
	--and KPName like '%PICRD_NSMLog%'
	and (
		EventMsg like '%03/15/2018 19:%'
		
	 )
	order by EventMsg



	SELECT  EventID, EventMsg, DATEADD(second,[LastOccurTime], CAST('1970-01-01 08:00:00' AS datetime))  As LastTime,[LastOccurTime]
  FROM [QDB].[dbo].[Event]
    where 
	ParentEventID is not null 
	and JobID = 751
	--and KPName like '%PICRD_NSMLog%'
	and (
		EventMsg like '%03/15/2018 23:%'
		
	 )
	order by EventMsg
