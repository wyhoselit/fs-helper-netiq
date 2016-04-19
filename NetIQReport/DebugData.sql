SELECT     TOP (200) DataID, ParentJobID, JobID, Config, nLogIter, MCMachineObjID, ObjID, KPID, StreamID, GraphID, Legend, DynamicLegendXMLPt, SchemaXMLPt, LogLimit, 
                      Color, Style, MaxVal, MinVal, HighWatermark, LowWatermark, Interval, MachineName, KPName, HiddenLegend, StreamName, ModificationTime, LastVal, StatAvgVal, 
                      StatMaxVal, StatMinVal, QDW_Flag, Status
FROM         ArchiveDataHeader
WHERE     (MachineName = 'CRM-AP-P01')
and legend like '%bytes throughput/sec'

select * from archiveDataHeader where Dataid = 2045

;select top (500)
 DataId, Value, dateadd(second,Time+(60*3),'19700101')  
 from dbo.ArchiveData 
 where dataid in (select DataId FROM         ArchiveDataHeader where  legend like '%bytes throughput/sec')
and dateadd(second,Time+(60*3) ,'19700101')  between '2008/10/1' and '2008/12/31'
order by Value desc


select 
max( Value), min(Value), avg(value)  from dbo.ArchiveData where dataid in
(select DataId FROM         ArchiveDataHeader where  legend like '%bytes throughput/sec')
--and dateadd(second,Time+(60*3) ,'19700101')  between '2008/10/1' and '2008/12/31'

