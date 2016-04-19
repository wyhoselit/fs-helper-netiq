


SELECT DATEADD(s,0,DATEADD(mm, DATEDIFF(m,0,getdate())-3,0)) FirstDay_PreviousMonth

select dateadd(dd,  DATEDIFF(dd,day(getdate()),getdate()),1)


select  getdate()
select  day(getdate())
select  DATEDIFF(dd,day(getdate()),getdate())
select dateadd(dd,  DATEDIFF(dd,day(getdate()),getdate()),1)

select LastDay = DATEADD(dd, DATEDIFF(dd,day(getdate()),getdate()), 1) 



Declare @Date datetime
select @Date = Getdate();

select  DateAdd(Month, 1 ,@Date - Day(@Date) )
select FirstDay =  DateAdd(Day, 1, @Date - Day(@Date) + 1) -1,LastDay =  DateAdd(Month, 1, @Date - Day(@Date) + 1) -1





select DATEPART(hh, getdate()),   convert(varchar(24), getdate(),112),   convert(varchar(13), getdate(),120), dateadd(hour, datediff(hour, 0,getdate()), 0)Hours,
 dateadd(d, datediff(d, 0,getdate()), 0) Date
 




    Declare @startdaytime     varchar(40)                     
    Declare @enddaytime       varchar(40)  
     


DECLARE @StartTime datetime, @EndTime datetime

select @StartTime = dateadd(m,-3,getdate()),@EndTime = dateadd(mm,-1,getdate())
select @startdaytime = '2011/8/1'  , @Enddaytime = '2011/9/1'

Declare @TimeZoneOffset int
SELECT @TimeZoneOffset = DATEDIFF(second,GetDate(),GetUTCDate());
print @TimeZoneOffset


Declare @localZoneOffset int
SELECT @localZoneOffset = DATEDIFF(second,GetUTCDate(),GetDate());
print @localZoneOffset

print @startTime
print  @EndTime
--Convert to UTC Time
 set @StartTime = Dateadd(minute,@TimeZoneOffset ,@StartTime)
 set @EndTime = Dateadd(minute,@TimeZoneOffset,@EndTime)

Print @StartTime
Print @EndTime

SELECT @StartTime = CONVERT(datetime,@startdaytime,120)
SELECT @EndTime   = CONVERT(datetime,@enddaytime,120)


Print '-------------'
Print @StartTime
Print @EndTime

select top 20 Time, dateadd(second,Time-@TimeZoneOffset,'19700101') as DateTime, convert(varchar(13),  dateadd(second,Time-@TimeZoneOffset,'19700101') ,120) as Hours,dateadd(hour, datediff(hour, 0,dateadd(second,Time-@TimeZoneOffset,'19700101')), 0)  from  dbo.ArchiveData