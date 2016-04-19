SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO

IF NOT EXISTS (SELECT * FROM  sys.sysobjects WHERE name = 'FSPerformanceHourly' AND type in (N'P', N'PC'))
	BEGIN
		EXECUTE ('CREATE PROCEDURE dbo.FSPerformanceHourly AS RETURN 1')
	END
GO


ALTER PROCEDURE [dbo].[FSPerformanceHourly]
      @viewidlist	varchar(1000) = ''		
     ,@servergrouplist	varchar(1000) = ''		
     ,@machinelist 	varchar(1000) = ''		
     ,@startdaytime     datetime        =''           
     ,@enddaytime       datetime      =''       
AS


SET NOCOUNT ON

   
   --Query
  Declare @StartTime Datetime
  Declare @EndTime Datetime

-- Default Date time for Last Quarter  
if (@startdaytime = '')
BeGIN
	--FirstDayOfLastQuarter 
	SELECT @StartTime = DATEADD(qq,DATEDIFF(qq,0,GETDATE())-1,0) 

END
else
BEGIN
	select @StartTime = CONVERT(datetime, @startdaytime,120)
END


if (@enddaytime = '')
BEGIN
	--LastDayOfLastQuarter
	SELECT @EndTime = DATEADD(qq,DATEDIFF(qq,0,GETDATE()),-1) 
END
else
BEGIN
	SELECT @EndTime   = CONVERT(datetime,@enddaytime,120)
END

print @StartTime
print @EndTime


Declare @TimeZoneOffset int
SELECT @TimeZoneOffset = DATEDIFF(second,GetDate(),GetUTCDate());
--print @TimeZoneOffset


Declare @localZoneOffset int
SELECT @localZoneOffset = DATEDIFF(second,GetUTCDate(),GetDate());
--print @localZoneOffset


select Machinename, Legend, [AVG] = avg(value),   dateadd(hour, datediff(hour, 0,dateadd(second,Time-@TimeZoneOffset,'19700101')), 0)   as Hours
From 
(
	select Machinename, DataID,
	Legend = 
	case 
		when Legend =  'PROCESSOR Utilization - Overall CPU^^%'  then 'CPU'
		when legend like 'MemPhysUsage%' then 'MEM' 
		when legend like '% : bytes sent/sec' then 'Bytes Send'
		when legend like '% : bytes received/sec'  then 'Bytes Received'
		when legend like 'Disk Throughput on%'  then 'Disk IO'
	end

	 From ArchiveDataHeader ADH  (NOLOCK)
	where ADH.Legend =  'PROCESSOR Utilization - Overall CPU^^%' 
/*	or ADH.legend like 'MemPhysUsage%'
	or ADH.legend like '% : bytes sent/sec'
	or ADH.legend like '% : bytes received/sec' 
	or ADH.legend like 'Disk Throughput on%'  
*/
)
DH
left join ArchiveData AD on AD.Dataid = DH.Dataid
and dateadd(second, AD.Time - @TimeZoneOffset, '19700101') BETWEEN @StartTime AND @EndTime
GROUP BY  Machinename, Legend, dateadd(hour, datediff(hour, 0,dateadd(second,Time-@TimeZoneOffset,'19700101')), 0)  
order by Machinename, Hours



SET NOCOUNT OFF

