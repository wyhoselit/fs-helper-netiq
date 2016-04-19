Declare @TimeZoneOffset int
SELECT @TimeZoneOffset = DATEDIFF(second,GetDate(),GetUTCDate());

select top 10 Time as [UnixTime],dateadd(second, Time, '19700101') as UTCTime  ,  dateadd(second, Time - @TimeZoneOffset, '19700101') as LocalTime  from dbo.Data