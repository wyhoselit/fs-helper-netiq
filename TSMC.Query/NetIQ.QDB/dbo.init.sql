IF OBJECT_ID ( 'dbo.init', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[init]
GO


CREATE PROCEDURE [dbo].[init]
	@version varchar(255),
	@siteid int = 0,
	@sitename varchar(255) = 'NetIQ'
WITH ENCRYPTION
AS
SET NOCOUNT ON




if not exists (select * from dbo.Version where Component = 'Repository')
  insert dbo.Version(MachineName, Component, Version) values (HOST_NAME(), 'Repository', @version)
else
  update dbo.Version set MachineName=HOST_NAME(),Version=@version where Component = 'Repository'

declare @now int
exec master..nq_now @now output
if not exists (select * from dbo.Site)
  insert dbo.Site(SiteID,Name,CreateTime,UpgradeTime) values (@siteid,@sitename,@now,@now)
else
  update dbo.Site set UpgradeTime=@now

if not exists (select * from dbo.modtime)
begin
  declare @i int
  select @i = 1
  while (@i <= 16)
  begin
    insert dbo.modtime values (@i, 0, 0, 1)
    select @i = @i+1 
  end
end


IF NOT EXISTS (SELECT 1 FROM dbo.modtime WHERE tabid = 1005)
	INSERT dbo.modtime (tabid, ins_upt, del, id)
		VALUES (1005, 0, 0, 1)

update statistics dbo.ObjectType
update statistics dbo.modtime


IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 1)
  INSERT dbo.GlobalPref VALUES ( 1, 'EventSupprTime', 1200)

IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 3)
  INSERT dbo.GlobalPref VALUES ( 3, 'ArchiveData', 1)
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 4)
  INSERT dbo.GlobalPref VALUES ( 4, 'DefaultDataLogLimit', 8)
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 5)
BEGIN
  
  DELETE dbo.GlobalPref WHERE id >=5 AND id <=12
  INSERT dbo.GlobalPref VALUES ( 5, 'GPREF_C1SEVERITY_MIN', 1)
  INSERT dbo.GlobalPref VALUES ( 6, 'GPREF_C1SEVERITY_MAX', 10)
  INSERT dbo.GlobalPref VALUES ( 7, 'GPREF_C2SEVERITY_MIN', 11)
  INSERT dbo.GlobalPref VALUES ( 8, 'GPREF_C2SEVERITY_MAX', 20)
  INSERT dbo.GlobalPref VALUES ( 9, 'GPREF_C3SEVERITY_MIN', 21)
  INSERT dbo.GlobalPref VALUES (10, 'GPREF_C3SEVERITY_MAX', 30)
  INSERT dbo.GlobalPref VALUES (11, 'GPREF_C4SEVERITY_MIN', 31)
  INSERT dbo.GlobalPref VALUES (12, 'GPREF_C4SEVERITY_MAX', 40)
END
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 13)
  INSERT dbo.GlobalPref VALUES (13, 'EventOccurCnt', 1)
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 14)
  INSERT dbo.GlobalPref VALUES (14, 'EnableSecurity', 0)
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 15)
  INSERT dbo.GlobalPref VALUES (15, 'DelActionJobInTaskDaily', 0)
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 16)
  INSERT dbo.GlobalPref VALUES (16, 'ReportMode', 0)
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 17)
  INSERT dbo.GlobalPref VALUES (17, 'ReportTimeZone', 0)
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 18)
  INSERT dbo.GlobalPref VALUES (18, 'ShowLastData', 0)
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 19)
  INSERT dbo.GlobalPref VALUES (19, 'LogDataDetail', 1)
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 20)
  INSERT dbo.GlobalPref VALUES (20, 'LogDataNIter', 1)
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 21)
  INSERT dbo.GlobalPref VALUES (21, 'StateChangeConfig', 0)
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 22)
  INSERT dbo.GlobalPref VALUES (22, 'AutoAckEventSeverity', 0)
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 23)
  INSERT dbo.GlobalPref VALUES (23, 'ArchiveEvent', 0)
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 24)
  INSERT dbo.GlobalPref VALUES (24, 'ArchiveEventConfig', 0)
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 25)
  INSERT dbo.GlobalPref VALUES (25, 'ArchiveEventConfigVal', 0)
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 26)
  INSERT dbo.GlobalPref VALUES (26, 'PurgeEventConfig', 1)
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 27)
  INSERT dbo.GlobalPref VALUES (27, 'PurgeEventConfigVal', 90)
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 28)
  INSERT dbo.GlobalPref VALUES (28, 'MaintainJobHistory', 0)
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 29)
  INSERT dbo.GlobalPref VALUES (29, 'MaintainActionHistory', 0) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 30)
  INSERT dbo.GlobalPref VALUES (30, 'UseLastEventCollapse', 1)
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 31)
  INSERT dbo.GlobalPref VALUES (31, 'LogDataAverage', 0)
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 32)
  INSERT dbo.GlobalPref VALUES (32, 'LogDataOnEvent', 0)
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 33)
  INSERT dbo.GlobalPref VALUES (33, 'LogDataPauseOnEventStopped', 0) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 34)
  INSERT dbo.GlobalPref VALUES (34, 'StateChangeAutoAckEventSeverity', 20) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 35)
  INSERT dbo.GlobalPref VALUES (35, 'ArchiveDataMonthsKept', 0) 

IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 36)
  INSERT dbo.GlobalPref VALUES (36, 'WorkHourSunday', 0) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 37)
  INSERT dbo.GlobalPref VALUES (37, 'WorkHourMonday', 0x0001FF00) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 38)
  INSERT dbo.GlobalPref VALUES (38, 'WorkHourTuesday', 0x0001FF00) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 39)
  INSERT dbo.GlobalPref VALUES (39, 'WorkHourWednesday', 0x0001FF00) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 40)
  INSERT dbo.GlobalPref VALUES (40, 'WorkHourThursday', 0x0001FF00) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 41)
  INSERT dbo.GlobalPref VALUES (41, 'WorkHourFriday', 0x0001FF00) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 42)
  INSERT dbo.GlobalPref VALUES (42, 'WorkHourSaturday', 0) 

IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 43)
  INSERT dbo.GlobalPref VALUES (43, 'NonWorkHourSunday', 0x00FFFFFF) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 44)
  INSERT dbo.GlobalPref VALUES (44, 'NonWorkHourMonday', 0x00FE00FF) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 45)
  INSERT dbo.GlobalPref VALUES (45, 'NonWorkHourTuesday', 0x00FE00FF) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 46)
  INSERT dbo.GlobalPref VALUES (46, 'NonWorkHourWednesday', 0x00FE00FF) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 47)
  INSERT dbo.GlobalPref VALUES (47, 'NonWorkHourThursday', 0x00FE00FF) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 48)
  INSERT dbo.GlobalPref VALUES (48, 'NonWorkHourFriday', 0x00FE00FF) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 49)
  INSERT dbo.GlobalPref VALUES (49, 'NonWorkHourSaturday', 0x00FFFFFF) 

IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 50)
  INSERT dbo.GlobalPref VALUES (50, 'WeekdaySunday', 0) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 51)
  INSERT dbo.GlobalPref VALUES (51, 'WeekdayMonday', 0x00FFFFFF) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 52)
  INSERT dbo.GlobalPref VALUES (52, 'WeekdayTuesday', 0x00FFFFFF) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 53)
  INSERT dbo.GlobalPref VALUES (53, 'WeekdayWednesday', 0x00FFFFFF) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 54)
  INSERT dbo.GlobalPref VALUES (54, 'WeekdayThursday', 0x00FFFFFF) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 55)
  INSERT dbo.GlobalPref VALUES (55, 'WeekdayFriday', 0x00FFFFFF) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 56)
  INSERT dbo.GlobalPref VALUES (56, 'WeekdaySaturday', 0) 

IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 57)
  INSERT dbo.GlobalPref VALUES (57, 'WeekendSunday', 0x00FFFFFF) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 58)
  INSERT dbo.GlobalPref VALUES (58, 'WeekendMonday', 0) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 59)
  INSERT dbo.GlobalPref VALUES (59, 'WeekendTuesday', 0) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 60)
  INSERT dbo.GlobalPref VALUES (60, 'WeekendWednesday', 0) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 61)
  INSERT dbo.GlobalPref VALUES (61, 'WeekendThursday', 0) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 62)
  INSERT dbo.GlobalPref VALUES (62, 'WeekendFriday', 0) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 63)
  INSERT dbo.GlobalPref VALUES (63, 'WeekendSaturday', 0x00FFFFFF) 

IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 64)
  INSERT dbo.GlobalPref VALUES (64, 'ArcAvgHourlyMonthsKept', 3) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 65)
  INSERT dbo.GlobalPref VALUES (65, 'ArcAvgDailyMonthsKept', 6) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 66)
  INSERT dbo.GlobalPref VALUES (66, 'EventCollapseConfig', 2) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 67)
  INSERT dbo.GlobalPref VALUES (67, 'PurgeJobEvent', 0) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 68)
  INSERT dbo.GlobalPref VALUES (68, 'PurgeJobData', 0) 
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 69)
  INSERT dbo.GlobalPref VALUES (69, 'EvtOccrIntv', 1)
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 70)
  INSERT dbo.GlobalPref VALUES (70, 'ReportData', 0)
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 71)
  INSERT dbo.GlobalPref VALUES (71, 'Prog_AutoAckEvent_Sev', 0)
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 72)
  INSERT dbo.GlobalPref VALUES (72, 'MaintainEventHistory', 0)
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 73)
  INSERT dbo.GlobalPref VALUES (73, 'ErrorOutJobRestart', 3)

IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 74)
  INSERT dbo.GlobalPref VALUES (74, 'NoArchiveDataDetail', 1)
  
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 144)
  INSERT dbo.GlobalPref VALUES (144, 'Default Action MC Location', 0)

IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 145)
  INSERT dbo.GlobalPref VALUES (145, 'Retry Count for DynamicView', 5)
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 146)
  INSERT dbo.GlobalPref VALUES (146, 'PurgeDataFromToday', 1)
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 147)
  INSERT dbo.GlobalPref VALUES (147, 'PurgeAllDataBatchSize', 10000)

IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 148)
  INSERT dbo.GlobalPref VALUES (148, 'GPREF_COLLECT_NODEDATA', 1)
 

declare @freqvalue int  
set @freqvalue=6 
declare @sqlstr nvarchar(256) 
Create Table #freqvalue(freq int)

IF EXISTS (select 1 from msdb.dbo.sysobjects where name = 'sysschedules') 
BEGIN
	IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 150)    
	BEGIN  
		SET @sqlstr=N'Insert into #freqvalue Select freq_subday_interval from msdb..sysschedules where name LIKE ''NetIQ%'' AND name LIKE ''%PurgeData%'''      
		EXEC(@sqlstr)
		SELECT @freqvalue=freq from #freqvalue
		INSERT dbo.GlobalPref VALUES (150,'PurgeDataHours',@freqvalue)     
	END  
	ELSE  
	BEGIN   
 		SET @sqlstr=N'Insert into #freqvalue Select freq_subday_interval from msdb..sysschedules where name LIKE ''NetIQ%'' AND name LIKE ''%PurgeData%'''
 		EXEC (@sqlstr)
		SELECT @freqvalue=freq from #freqvalue 
 		UPDATE dbo.GlobalPref Set val=@freqvalue where id=150  

	END
END  
ELSE
BEGIN
IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 150)    
	BEGIN  
		SET @sqlstr=N'Insert into #freqvalue Select freq_subday_interval from msdb..sysjobschedules where name LIKE ''NetIQ%'' AND name LIKE ''%PurgeData%'''
		EXEC(@sqlstr)
		SELECT @freqvalue=freq from #freqvalue 
		INSERT dbo.GlobalPref VALUES (150,'PurgeDataHours',@freqvalue)     
	END  
	ELSE  
	BEGIN   
		SET @sqlstr=N'Insert into #freqvalue Select freq_subday_interval from msdb..sysjobschedules where name LIKE ''NetIQ%'' AND name LIKE ''%PurgeData%'''
		EXEC(@sqlstr)
		SELECT @freqvalue=freq from #freqvalue
		UPDATE dbo.GlobalPref Set val=@freqvalue where id=150  
  
	END
END




IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 149)
  INSERT dbo.GlobalPref VALUES (149, 'GPREF_DELAY_PJOB_STATUS', 0)
  

Declare @theflag int 
SELECT @theflag = 0 
IF EXISTS (SELECT 1 FROM dbo.GlobalPref WHERE id = 172)
  UPDATE dbo.GlobalPref SET val = @theflag WHERE id = 172 
ELSE
  INSERT dbo.GlobalPref VALUES ( 172, 'ActivateCreateDataFixInAM6SP1', @theflag) 

SELECT @theflag = 0 
IF EXISTS (SELECT 1 FROM dbo.GlobalPref WHERE id = 173)
  UPDATE dbo.GlobalPref SET val = @theflag WHERE id = 173 
ELSE
  INSERT dbo.GlobalPref VALUES ( 173, 'GroomByJobPropInAM6SP1', @theflag) 


IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 174)
  INSERT dbo.GlobalPref VALUES (174, 'DisplayProxyEvents', 0)





IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 175)
  INSERT dbo.GlobalPref VALUES (175, 'Restart_Stopped_PolicyJobs', 0)

IF NOT EXISTS (SELECT * FROM dbo.GlobalPref WHERE id = 9999)
  INSERT dbo.GlobalPref VALUES (9999, 'NQ_DEBUG', 0)




IF NOT EXISTS (SELECT * FROM dbo.CustomActionSchedule WHERE id = 6)
BEGIN
	DELETE dbo.CustomActionSchedule
	DECLARE @idx int, @counterx int, @namex varchar(128)
	SET @idx = 5
	SET @counterx = 1
	WHILE (@counterx < 16)
	BEGIN
		SELECT @namex = 'Custom'+convert(varchar(2),@counterx), @idx = @idx+1
		INSERT dbo.CustomActionSchedule(id,name,val0,val1,val2,val3,val4,val5,val6) 
			VALUES (@idx, @namex, 0, 0x0001FF00, 0x0001FF00, 0x0001FF00, 0x0001FF00, 0x0001FF00, 0) 
		SET @counterx = @counterx + 1
	END
END


TRUNCATE TABLE dbo.Ssp
EXEC dbo.InitSsp


IF NOT EXISTS (SELECT * FROM dbo.QDW_DTSModTime WHERE EndModTime = 2000000000)
  INSERT	dbo.QDW_DTSModTime (tabid, StartModTime, EndModTime, DTSLineage_Short)
   SELECT	tabid, 0, 2000000000, 0 FROM dbo.modtime
IF NOT EXISTS (SELECT * FROM dbo.QDW_DTSModTime WHERE tabid = 881)
  INSERT	dbo.QDW_DTSModTime (tabid, StartModTime, EndModTime, DTSLineage_Short)
   VALUES (881, 0, 0, 0)  
IF NOT EXISTS (SELECT * FROM dbo.QDW_DTSModTime WHERE tabid = 882)
  INSERT	dbo.QDW_DTSModTime (tabid, StartModTime, EndModTime, DTSLineage_Short)
   VALUES (882, 0, 0, 0)  
IF NOT EXISTS (SELECT * FROM dbo.QDW_DTSModTime WHERE tabid = 883)
  INSERT	dbo.QDW_DTSModTime (tabid, StartModTime, EndModTime, DTSLineage_Short)
   VALUES (883, 0, 0, 0)  
IF NOT EXISTS (SELECT * FROM dbo.QDW_DTSModTime WHERE tabid = 884)
  INSERT	dbo.QDW_DTSModTime (tabid, StartModTime, EndModTime, DTSLineage_Short)
   VALUES (884, 0, 0, 0)  
IF NOT EXISTS (SELECT * FROM dbo.QDW_DTSModTime WHERE tabid = 885)
  INSERT	dbo.QDW_DTSModTime (tabid, StartModTime, EndModTime, DTSLineage_Short)
   VALUES (885, 0, 0, 0)  
IF NOT EXISTS (SELECT * FROM dbo.QDW_DTSModTime WHERE tabid = 886)
  INSERT	dbo.QDW_DTSModTime (tabid, StartModTime, EndModTime, DTSLineage_Short)
   VALUES (886, 0, 2000000000, 0)  
IF NOT EXISTS (SELECT * FROM dbo.QDW_DTSModTime WHERE tabid = 887)
  INSERT	dbo.QDW_DTSModTime (tabid, StartModTime, EndModTime, DTSLineage_Short)
   VALUES (887, 0, 2000000000, 0)  
IF NOT EXISTS (SELECT * FROM dbo.QDW_DTSModTime WHERE tabid = 888)
  INSERT	dbo.QDW_DTSModTime (tabid, StartModTime, EndModTime, DTSLineage_Short)
   VALUES (888, 0, 2000000000, 0)  
IF NOT EXISTS (SELECT * FROM dbo.QDW_DTSModTime WHERE tabid = 889)
  INSERT	dbo.QDW_DTSModTime (tabid, StartModTime, EndModTime, DTSLineage_Short)
   VALUES (889, 0, 2000000000, 0)  
IF NOT EXISTS (SELECT * FROM dbo.QDW_DTSModTime WHERE tabid = 890)
  INSERT	dbo.QDW_DTSModTime (tabid, StartModTime, EndModTime, DTSLineage_Short)
   VALUES (890, 0, 2000000000, 0)  
IF NOT EXISTS (SELECT * FROM dbo.QDW_DTSModTime WHERE tabid = 891)
  INSERT	dbo.QDW_DTSModTime (tabid, StartModTime, EndModTime, DTSLineage_Short)
   VALUES (891, 0, 2000000000, 0)  
IF NOT EXISTS (SELECT * FROM dbo.QDW_DTSModTime WHERE tabid = 892)
  INSERT	dbo.QDW_DTSModTime (tabid, StartModTime, EndModTime, DTSLineage_Short)
   VALUES (892, 0, 2000000000, 0)  


 



EXEC sp_recompile task_util
EXEC sp_recompile task_util



EXEC dbo.task_util 1,1
EXEC dbo.task_utilExt 1,1






IF NOT EXISTS (SELECT 1 FROM dbo.ArchiveDataPreserveLegend)
Begin
	
	Insert Into ArchiveDataPreserveLegend (HiddenLegend, Active) Values('Top Processes Consuming the CPU%', 1)
	 
	
	
	Insert Into ArchiveDataPreserveLegend (HiddenLegend, Active) Values('Ldsk: %AVAIL%', 1)
	 
	 
	
	Insert Into ArchiveDataPreserveLegend (HiddenLegend, Active) Values('Ldsk: %USED%', 1)
	 
	
	
	 
	 
	
	
	
	 
	 
	
	 
	
	
	Insert Into ArchiveDataPreserveLegend (HiddenLegend, Active) Values('%Mail Size Sent by Top%Senders%', 1)
	 
	 
	
	Insert Into ArchiveDataPreserveLegend (HiddenLegend, Active) Values('%Mail Number Sent by Top%Senders%', 1)
	 
	
	
	Insert Into ArchiveDataPreserveLegend (HiddenLegend, Active) Values('%Mail Size Received by Top%Receivers%', 1)
	 
	 
	
	Insert Into ArchiveDataPreserveLegend (HiddenLegend, Active) Values('%Mail Number Received by Top%Receivers%', 1)
	 
	
	
	Insert Into ArchiveDataPreserveLegend (HiddenLegend, Active) Values('%TopNISMailboxRes%', 1)
	 
	
	
	Insert Into ArchiveDataPreserveLegend (HiddenLegend, Active) Values('%Top%DBs', 1)
	 
	
	
	Insert Into ArchiveDataPreserveLegend (HiddenLegend, Active) Values('%user count%', 1)
	 
	
	Insert Into ArchiveDataPreserveLegend (HiddenLegend, Active) Values('Total user count%', 1)
	 
	
	
	Insert Into ArchiveDataPreserveLegend (HiddenLegend, Active) Values('%total mailboxes%', 1)
	 
	
	
	Insert Into ArchiveDataPreserveLegend (HiddenLegend, Active) Values('%messaging server count%', 1)
	
	
	
	 
	
	
	Insert Into ArchiveDataPreserveLegend (HiddenLegend, Active) Values('Total mailboxes on messaging servers%', 1)
	 
	
	
	Insert Into ArchiveDataPreserveLegend (HiddenLegend, Active) Values('Total messaging server count%', 1)
	 
	
	
	Insert Into ArchiveDataPreserveLegend (HiddenLegend, Active) Values('CPU (msec) @%', 1)
	 
	
	
	Insert Into ArchiveDataPreserveLegend (HiddenLegend, Active) Values('Disk I/O @%', 1)
	 
	
	
	Insert Into ArchiveDataPreserveLegend (HiddenLegend, Active) Values('Locks held @%', 1)
	 
	
	
	Insert Into ArchiveDataPreserveLegend (HiddenLegend, Active) Values('Memory pages @%', 1)
	
	
	Insert Into ArchiveDataPreserveLegend (HiddenLegend, Active) Values('Response Time%', 1)
	Insert Into ArchiveDataPreserveLegend (HiddenLegend, Active) Values('Percent Available%', 1)
	Insert Into ArchiveDataPreserveLegend (HiddenLegend, Active) Values('Traceroute Latency%', 1)
	Insert Into ArchiveDataPreserveLegend (HiddenLegend, Active) Values('Exception Traceroute Latency%', 1)
End  



CREATE TABLE #reportJob (
	JobID int,
	IsDetail int DEFAULT (-1),
	ParameterXMLPt int DEFAULT (-1),
	ParameterXML Text NULL,
	StartIdx int DEFAULT (0),
	EndIdx int DEFAULT (0),
	StrSize int DEFAULT (0),
	ShortXML varchar(4000) NULL,
	KSName varchar(256) NULL,
)

INSERT #reportJob (JobID, IsDetail, ParameterXMLPt)
	SELECT A.JobID, 0, B.ParameterXMLPt
	FROM dbo.Job A, dbo.Props B
	WHERE A.Status & 0x08008001 = 0x8001  
	AND A.ParentJobID IS NOT NULL  
	AND A.PropID = B.PropID


UPDATE A
	SET A.IsDetail = 1
	FROM #reportJob A, dbo.TextPt B
	WHERE A.ParameterXMLPt = B.TextPointerID
	AND (	B.TextField LIKE '%<Desc>Generates a report containing information returned by Knowledge Scripts that prepare data for presentation in an XML format. If the data is not in an XML format, use the ReportAM_PlainDataInfo script. Click Help for more information.%</Desc>%'
		OR 
		B.TextField LIKE '%<Desc>Generate a report listing the details of data points in specified data streams. Details include the data point value, and the time at which the data point was collected. If the data is presented using an XML format, use the ReportAM_DetailData script.  Click Help for more information.</Desc>%'
		)


DELETE #reportJob where IsDetail <> 1


UPDATE A
	SET ParameterXML = B.TextField
	FROM #reportJob A, dbo.TextPt B
	WHERE A.ParameterXMLPt = B.TextPointerID


UPDATE #reportJob
	SET ShortXML = SUBSTRING(ParameterXML, PATINDEX ('%<Param name="PRM_KSNAME">%', ParameterXML), 1000)


UPDATE #reportJob
	SET StartIdx = PATINDEX('%<Value>%', ShortXML) + DATALENGTH('<Value>'),
	    EndIdx =  PATINDEX('%</Value>%', ShortXML) 


UPDATE #reportJob
	SET KSName = SUBSTRING(ShortXML, StartIdx, EndIdx - StartIdx)
	WHERE StartIdx > 0
	AND EndIdx - StartIdx > 0


DELETE #reportJob
	WHERE KSName IS NULL
	OR KSName =''


INSERT dbo.ArchiveDataPreserveLegend (HiddenLegend, Active)
	SELECT DISTINCT A.HiddenLegend, 1
		FROM dbo.DataHeader A, #reportJob B
		WHERE A.KPName LIKE '%:' + B.KSName
		OR A.KPName = B.KSName

DROP TABLE #reportJob
DROP TABLE #freqvalue



GO


