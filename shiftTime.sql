declare  @shiftDay  int;
Declare @TimeZoneOffset int
SELECT @TimeZoneOffset = DATEDIFF(second,GetDate(),GetUTCDate());

set @shiftDay = 0


select BeforeMinTime = dateadd(second, Min(LastOccurTime) - @TimeZoneOffset, '19700101') ,BeforeMaxTime= dateadd(second, Max(LastOccurTime) - @TimeZoneOffset, '19700101')  from [QDB].[dbo].[Event] ;



UPDATE [QDB].[dbo].[Event]
   SET [LastOccurTime] = [LastOccurTime]+(60*60*24*@shiftDay) --+(60*60*24*180)
      ,[ModificationTime] = ModificationTime+(60*60*24*@shiftDay) --+(60*60*24*180)
      

UPDATE dbo.EventDetail
set FirstOccurTime = FirstOccurTime + ((60*60*24*@shiftDay) )
,AckTime = AckTime + ((60*60*24*@shiftDay))

select  AfterMinTime = dateadd(second, Min(LastOccurTime) - @TimeZoneOffset, '19700101') ,AfterMaxTime= dateadd(second, Max(LastOccurTime) - @TimeZoneOffset, '19700101')  from [QDB].[dbo].[Event];

