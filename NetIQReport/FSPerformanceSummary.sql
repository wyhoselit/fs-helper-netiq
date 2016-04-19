SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO

IF NOT EXISTS (SELECT * FROM  sys.sysobjects WHERE name = 'FSPerformanceSummary' AND type in (N'P', N'PC'))
	BEGIN
		EXECUTE ('CREATE PROCEDURE dbo.FSPerformanceSummary AS RETURN 1')
	END
GO


ALTER PROCEDURE [dbo].[FSPerformanceSummary]
   @startdaytime     datetime         =''           
     ,@enddaytime      datetime      =''      
    , @machinelist 	nvarchar(1000) = ''		
    
AS


SET NOCOUNT ON

   
   --Query
  Declare @StartTime Datetime
  Declare @EndTime Datetime

-- Default Date time for Last Quarter  
if (@startdaytime = '' or @startdaytime is null)
BeGIN
	--FirstDayOfLastQuarter 
	--SELECT @StartTime = DATEADD(qq,DATEDIFF(qq,0,GETDATE())-1,0)
	-- FirstDay of Last 3month 
	SELECT @StartTime = DATEADD(s,0,DATEADD(mm, DATEDIFF(m,0,getdate())-3,0)) 


END
else
BEGIN
	select @StartTime =  @startdaytime  -- CONVERT(datetime, @startdaytime,120)
END


if (@enddaytime = '' or @enddaytime is null)
BEGIN
	--LastDayOfLastQuarter
	--SELECT @EndTime = DATEADD(qq,DATEDIFF(qq,0,GETDATE()),-1) 
	--First day of this month/Last day of last month
	select @EndTime = dateadd(dd,  DATEDIFF(dd,day(getdate()),getdate()),-1)
	
END
else
BEGIN
	-- date +1
	SELECT @EndTime   =  CONVERT(datetime,@enddaytime,120) --dateadd(dd,1, @enddaytime) --
END

--select @machinelist = '''' + @machinelist + ''''

print @StartTime
print @EndTime
print 'machinelist '  + @machinelist 

Declare @TimeZoneOffset int
SELECT @TimeZoneOffset = DATEDIFF(second,GetDate(),GetUTCDate());
--print @TimeZoneOffset


Declare @localZoneOffset int
SELECT @localZoneOffset = DATEDIFF(second,GetUTCDate(),GetDate());
--print @localZoneOffset


select m.MachineName, 
[CPU MAX] = cpu.[max] , [CPU AVG] = cpu.[avg], [CPU MIN] = cpu.[min],
[MEM MAX] = mem.[max] , [MEM AVG] = mem.[avg], [MEM MIN] = mem.[min]
,[DISK IO MAX] = diskio.[max] , [DISK IO AVG] = diskio.[avg], [DISK IO MIN] = diskio.[min]
,[KBytes Sent MAX] = BytesSent.[max]/1024 , [KBytes Sent AVG] = BytesSent.[avg]/1024, [KBytes Sent MIN] = BytesSent.[min]/1024
,[KBytes Received MAX] = BytesReceived.[max]/1024 , [KBytes Received AVG] = BytesReceived.[avg]/1024, [KBytes Received MIN] = BytesReceived.[min]/1024
FROM 
(select 
MachineName
from  dbo.ArchiveDataHeader (NOLOCK)
WHERE (@machinelist is null or @machinelist = '' or @machinelist = '[ALL]'
or MachineName in (select txt_value from dbo.fn_ParseText2Table(@machinelist,',') ))
 group by MachineName
)
m
cross apply 
(
select max(value) [max], avg(value) [avg], min(value) [min] from ArchiveData ad  (NOLOCK)
where value >= 0 and ad.dataid in
	( select dataid  from dbo.ArchiveDataHeader tdh  (NOLOCK)
			where tdh.machinename = m.machinename 
			and tdh.legend =  'PROCESSOR Utilization - Overall CPU^^%'  ) 
			--and Time between 
			AND dateadd(second, Time - @TimeZoneOffset, '19700101') BETWEEN @StartTime AND @EndTime
) CPU
cross apply 
(
select max(value) [max], avg(value) [avg], min(value) [min] from ArchiveData ad  (NOLOCK)
where value >= 0 and  ad.dataid in
	( select dataid  from dbo.ArchiveDataHeader tdh  (NOLOCK)
			where tdh.machinename = m.machinename 
			and tdh.legend like 'MemPhysUsage%'  ) 
			--and Time between 
			AND dateadd(second, Time - @TimeZoneOffset, '19700101') BETWEEN @StartTime AND @EndTime
) MEM
cross apply 
(
--Monitors physical disk reads and writes in kilobytes per second.
select max(value) [max], avg(value) [avg], min(value) [min] from ArchiveData ad  (NOLOCK)
where value >= 0 and ad.dataid in
	( select dataid  from dbo.ArchiveDataHeader tdh  (NOLOCK)
			where tdh.machinename = m.machinename 
			and tdh.legend like 'Disk Throughput on%'  ) 
			--and Time between 
			AND dateadd(second, Time - @TimeZoneOffset, '19700101') BETWEEN @StartTime AND @EndTime
) DISKIO
cross apply 
(
select max(value) [max], avg(value) [avg], min(value) [min] from ArchiveData ad  (NOLOCK)
where value between 0 and 134217728  and ad.dataid in
	( select dataid  from dbo.ArchiveDataHeader tdh  (NOLOCK)
			where tdh.machinename = m.machinename 
			and tdh.legend like '% : bytes sent/sec'  ) 
			--and Time between 
			AND dateadd(second, Time - @TimeZoneOffset, '19700101') BETWEEN @StartTime AND @EndTime
) BytesSent
cross apply 
(
select max(value) [max], avg(value) [avg], min(value) [min] from ArchiveData ad (NOLOCK)
where  value between 0 and 134217728  and  ad.dataid in
	( select dataid  from dbo.ArchiveDataHeader tdh  (NOLOCK)
			where tdh.machinename = m.machinename 
			and tdh.legend like '% : bytes received/sec'  ) 
			--and Time between 
			AND dateadd(second, Time - @TimeZoneOffset, '19700101') BETWEEN @StartTime AND @EndTime
) BytesReceived

--where not( cpu.avg is null and mem.avg is null and diskio.avg is null and BytesSent.avg is null and BytesReceived.avg is null)
order by MachineName


SET NOCOUNT OFF

