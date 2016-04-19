-- Input
    Declare @startdaytime     varchar(40)                     
    Declare @enddaytime       varchar(40)  
    
select @startdaytime = '2008/9/1', @enddayTime = '2008/12/30'
    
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


select m.MachineName, 
[CPU MAX] = cpu.[max] , [CPU AVG] = cpu.[avg], [CPU MIN] = cpu.[min],
[MEM MAX] = mem.[max] , [MEM AVG] = mem.[avg], [MEM MIN] = mem.[min]
,[DISK IO MAX] = diskio.[max] , [DISK IO AVG] = diskio.[avg], [DISK IO MIN] = diskio.[min]
,[KBytes Sent MAX] = BytesSent.[max]/1024 , [KBytes Sent AVG] = BytesSent.[avg]/1024, [KBytes Sent MIN] = BytesSent.[min]/1024
,[KBytes Received MAX] = BytesReceived.[max]/1024 , [KBytes Received AVG] = BytesReceived.[avg]/1024, [KBytes Received MIN] = BytesReceived.[min]/1024
FROM 
(select 
MachineName
from  dbo.ArchiveDataHeader (NOLOCK) group by MachineName
)
m
cross apply 
(
select max(value) [max], avg(value) [avg], min(value) [min] from ArchiveData ad  (NOLOCK)
where ad.dataid in
	( select dataid  from dbo.ArchiveDataHeader tdh  (NOLOCK)
			where tdh.machinename = m.machinename 
			and tdh.legend =  'PROCESSOR Utilization - Overall CPU^^%'  ) 
			--and Time between 
			AND dateadd(second, Time - @TimeZoneOffset, '19700101') BETWEEN @StartTime AND @EndTime
) CPU
cross apply 
(
select max(value) [max], avg(value) [avg], min(value) [min] from ArchiveData ad  (NOLOCK)
where ad.dataid in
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
where ad.dataid in
	( select dataid  from dbo.ArchiveDataHeader tdh  (NOLOCK)
			where tdh.machinename = m.machinename 
			and tdh.legend like 'Disk Throughput on%'  ) 
			--and Time between 
			AND dateadd(second, Time - @TimeZoneOffset, '19700101') BETWEEN @StartTime AND @EndTime
) DISKIO
cross apply 
(
select max(value) [max], avg(value) [avg], min(value) [min] from ArchiveData ad  (NOLOCK)
where ad.dataid in
	( select dataid  from dbo.ArchiveDataHeader tdh  (NOLOCK)
			where tdh.machinename = m.machinename 
			and tdh.legend like '% : bytes sent/sec'  ) 
			--and Time between 
			AND dateadd(second, Time - @TimeZoneOffset, '19700101') BETWEEN @StartTime AND @EndTime
) BytesSent
cross apply 
(
select max(value) [max], avg(value) [avg], min(value) [min] from ArchiveData ad (NOLOCK)
where ad.dataid in
	( select dataid  from dbo.ArchiveDataHeader tdh  (NOLOCK)
			where tdh.machinename = m.machinename 
			and tdh.legend like '% : bytes received/sec'  ) 
			--and Time between 
			AND dateadd(second, Time - @TimeZoneOffset, '19700101') BETWEEN @StartTime AND @EndTime
) BytesReceived

order by MachineName