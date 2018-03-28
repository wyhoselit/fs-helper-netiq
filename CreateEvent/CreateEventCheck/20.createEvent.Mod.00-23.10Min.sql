Declare @CheckDate  nvarchar(30) = '2018-03-21';
Declare @jobID  int = 20;


Select min(ModTime) as TIme, Count(*) as Total 
From(
SELECT  

	DATEPART(YEAR, DATEADD(second,[Modificationtime], CAST('1970-01-01 08:00:00' AS datetime))) as Y,
	DATEPART(MONTH, DATEADD(second,[Modificationtime], CAST('1970-01-01 08:00:00' AS datetime))) as M,
	DATEPART(DAY,DATEADD(second,[Modificationtime], CAST('1970-01-01 08:00:00' AS datetime))) as D,
	DATEPART(HOUR, DATEADD(second,[Modificationtime], CAST('1970-01-01 08:00:00' AS datetime))) as H,
	DATEPART(MINUTE, DATEADD(second,[Modificationtime], CAST('1970-01-01 08:00:00' AS datetime))) / 10 as M10,
	DATEPART(MINUTE, DATEADD(second,[Modificationtime], CAST('1970-01-01 08:00:00' AS datetime))) / 5 as M5,
	DATEADD(second,[Modificationtime], CAST('1970-01-01 08:00:00' AS datetime))  As ModTime
  FROM [QDB].[dbo].[Event] WITH (NOLOCK)
    where 
	ParentEventID is not null 
	and JobID = @jobID
	and (
		convert(varchar(10), DATEADD(second,[Modificationtime], CAST('1970-01-01 08:00:00' AS datetime)), 120)  = @CheckDate 
	 )
	) as TimeGroup
	GROUP BY Y,M,D,H,M10
	Order by Time desc