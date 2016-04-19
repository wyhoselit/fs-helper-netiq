SELECT    
CPU.[max], CPU.[avg], CPU.[min],
MEM.[max], MEM.[avg],MEM.[min],
 DataID, ParentJobID, JobID, Config, nLogIter, MCMachineObjID, ObjID, KPID, StreamID, GraphID, Legend, DynamicLegendXMLPt, SchemaXMLPt, 
                      LogLimit, Color, Style, MaxVal, MinVal, HighWatermark, LowWatermark, Interval, PtCount, ModificationTime, Status, MachineName, KPName, IconID, 
                      HiddenLegend, StreamName, LastVal, StatAvgVal, StatMaxVal, StatMinVal, ReservedInteger1, ReservedInteger2, ReservedVarchar1, QDW_Flag
FROM         DataHeader DH
CROSS APPLY
(select max(value) [max], avg(value) [avg], min(value) [min] from ArchiveData dcpu
where dcpu.dataid = dh.dataid and dh.legend like 'PROCESSOR Utilization - Overall CPU^^[%]'  ) CPU
CROSS APPLY
(select max(value) [max], avg(value) [avg], min(value) [min] from ArchiveData dmem
where dmem.dataid = dh.dataid and dh.legend like 'MemPhysUsage%'  ) MEM

WHERE     
(Legend like 'PROCESSOR Utilization - Overall CPU^^[%]') OR
                      (Legend = 'MemPhysUsage^^%') 