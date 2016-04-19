Declare @TimeZoneOffset int
SELECT @TimeZoneOffset = DATEDIFF(second,GetDate(),GetUTCDate());
--print @TimeZoneOffset


select MIN(sqltime) as MonlthlyMIN, MAX(sqlTime) as MonlthlyMAX from dbo.ArcAvgMonthlyData


select MIN(sqltime) as DailyMIN, MAX(sqlTime) as DailyMAX from dbo.ArcAvgDailyData

select MIN(sqltime) as HourlyMIN, MAX(sqlTime) as HourlyMAX from  dbo.ArcAvgHourlyData


select dateadd(second, MIN(Time) - @TimeZoneOffset, '19700101')  as ArcMIN,dateadd(second, MAX(Time) - @TimeZoneOffset, '19700101')   as ArcMAX from dbo.ArchiveData

select dateadd(second, MIN(Time) - @TimeZoneOffset, '19700101')  as DataMIN,dateadd(second, MAX(Time) - @TimeZoneOffset, '19700101')   as DataMAX from dbo.Data
