SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO

IF NOT EXISTS (SELECT * FROM  sys.sysobjects WHERE name = 'FSPerformanceGroupHourly' AND type in (N'P', N'PC'))
	BEGIN
		EXECUTE ('CREATE PROCEDURE dbo.FSPerformanceGroupHourly AS RETURN 1')
	END
GO

ALTER PROCEDURE [dbo].[FSPerformanceGroupHourly]
      @viewidlist	varchar(1000) = ''		
     ,@servergrouplist	varchar(1000) = ''		
     ,@machinelist 	varchar(1000) = ''		
     ,@startdaytime     datetime       =''           
     ,@enddaytime     datetime     =''       
AS


SET NOCOUNT ON

   
   --Query
  Declare @StartTime Datetime
  Declare @EndTime Datetime

-- Default Date time for -Last Quarter-  Firstday before 3month  
if (@startdaytime = ''  or @startdaytime is null)
BeGIN
	--FirstDayOfLastQuarter 
	--SELECT @StartTime = DATEADD(qq,DATEDIFF(qq,0,GETDATE())-1,0)
	-- FirstDay of Last 3month 
	SELECT @StartTime = DATEADD(s,0,DATEADD(mm, DATEDIFF(m,0,getdate())-3,0)) 


END
else
BEGIN
	select @StartTime = CONVERT(datetime, @startdaytime,120)
END


if (@enddaytime = '' or @enddaytime is null)
BEGIN
	--LastDayOfLastQuarter
	--SELECT @EndTime = DATEADD(qq,DATEDIFF(qq,0,GETDATE()),-1) 
	--First day of this month
	select @EndTime = dateadd(dd,  DATEDIFF(dd,day(getdate()),getdate()),-1)
	
END
else
BEGIN
-- add 1 day
	SELECT @EndTime   = CONVERT(datetime,@enddaytime,120) --dateadd(dd,1, @enddaytime) --
END

print @StartTime
print @EndTime


Declare @TimeZoneOffset int
SELECT @TimeZoneOffset = DATEDIFF(second,GetDate(),GetUTCDate());
--print @TimeZoneOffset


Declare @localZoneOffset int
SELECT @localZoneOffset = DATEDIFF(second,GetUTCDate(),GetDate());
--print @localZoneOffset


select Machinename,  Legend
--,[MAX]=
--	case when Legend like 'LAN%'  then max(value)/1024
--	else max(value)
--end

, [AVG] = 
	case   
	when Legend like 'LAN%' then avg(value)/1024
	else avg(value)
end

--,[MIN]=
--	case when Legend like 'LAN%'  then min(value)/1024
--	else min(value)
--end
,  dateadd(hour, datediff(hour, 0,dateadd(second,Time-@TimeZoneOffset,'19700101')), 0) as Hour
From 
(
	select MachineName, DataID,
	Legend = 
	case 
		when Legend =  'PROCESSOR Utilization - Overall CPU^^%'  then ' CPU'
		when legend like 'MemPhysUsage%' then ' MEM' 
		when legend like '% : bytes sent/sec' then 'LAN KBytes Send'
		when legend like '% : bytes received/sec'  then 'LAN KBytes Received'
		when legend like 'Disk Throughput on%'  then 'Disk IO'
	end

	 From ArchiveDataHeader ADH  (NOLOCK)
	where  (@machinelist is null or @machinelist = '' or @machinelist = '[ALL]'
	or MachineName in (select txt_value from dbo.fn_ParseText2Table(@machinelist,',') ))
	and  (ADH.Legend =  'PROCESSOR Utilization - Overall CPU^^%' 
	or ADH.legend like 'MemPhysUsage%'
	or ADH.legend like '% : bytes sent/sec'
	or ADH.legend like '% : bytes received/sec' 
	or ADH.legend like 'Disk Throughput on%'  
	)
)
DH
left join ArchiveData AD (NOLOCK)  on AD.Dataid = DH.Dataid
where  dateadd(second, AD.Time - @TimeZoneOffset, '19700101') BETWEEN @StartTime AND @EndTime
and value between 0 and 134217728 
and value is not NULL
GROUP BY  Machinename, Legend, dateadd(hour, datediff(hour, 0,dateadd(second,Time-@TimeZoneOffset,'19700101')), 0)

order by  Machinename, Legend, Hour



SET NOCOUNT OFF

