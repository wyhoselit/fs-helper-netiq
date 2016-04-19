IF OBJECT_ID ( 'dbo.ArchiveDaily', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[ArchiveDaily]
GO


CREATE PROCEDURE [dbo].[ArchiveDaily]
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @sqlnow datetime, @sqltime datetime, @youngest int, @months int
DECLARE @secdiff int, @aggtime int
DECLARE @dataid int, @biasedtime int
DECLARE @mt int
DECLARE @minvalue float, @maxvalue float, @avgvalue float 
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'ArchiveDaily', @pidx output, @stime output
EXEC master..nq_time @mt out
SELECT @months = val FROM dbo.GlobalPref WHERE name = 'ArcAvgHourlyMonthsKept'
IF (@months IS NULL)
	SELECT @months = -3  
ELSE 
	SELECT @months = -1*@months
SELECT @youngest = MAX(Time) FROM dbo.ArcAvgHourlyData
SELECT @sqlnow = DATEADD(SECOND, @youngest, '1/1/1970') 
SELECT @sqltime = DATEADD(month, @months, @sqlnow)
SELECT @secdiff = DATEDIFF(second, @sqltime, @sqlnow)
SELECT @aggtime = @youngest - @secdiff  
SELECT @aggtime = FLOOR(@aggtime/86400)*86400 - 1 




DECLARE @StartTime Datetime
SELECT  @StartTime =convert(datetime,'1/1/1970')


CREATE TABLE #dataid (DataID int)
INSERT #dataid (DataID) SELECT DISTINCT DataID FROM dbo.ArcAvgHourlyData WHERE Time <= @aggtime

DECLARE dataid_cursor CURSOR FOR 
	SELECT DataID FROM #dataid
OPEN dataid_cursor
FETCH NEXT FROM dataid_cursor INTO @dataid
WHILE (@@FETCH_STATUS = 0)
BEGIN
	SET ROWCOUNT 1 
	SELECT @biasedtime = Time-BiasedTime FROM dbo.ArcAvgHourlyData WHERE DataID = @dataid  
	SET ROWCOUNT 0
	DELETE dbo.workarchive
	INSERT dbo.workarchive (worktime, MinValue, MaxValue, AvgValue, SumValue, CountValue)
	 SELECT FLOOR(Time/86400)*86400,  
		MinValue, MaxValue, AvgValue, SumValue, CountValue
	  FROM dbo.ArcAvgHourlyData 
	   WHERE Time <= @aggtime
	   AND DataID = @dataid

	IF NOT EXISTS (SELECT * FROM dbo.ArcAvgDailyDataHeader WHERE DataID = @dataid)
	BEGIN  
		INSERT dbo.ArcAvgDailyDataHeader (
				DataID, JobID, MCMachineObjID, KPID, StreamID, GraphID, 
				Legend, LogLimit, Color, Style, MaxVal, MinVal, HighWatermark, LowWatermark, 
				Interval, MachineName, KPName, HiddenLegend, StreamName, 
				LastVal, StatAvgVal, StatMaxVal, StatMinVal, ModificationTime)
		SELECT 		DataID, JobID, MCMachineObjID, KPID, StreamID, GraphID, 
				Legend, LogLimit, Color, Style, MaxVal, MinVal, HighWatermark, LowWatermark, 
				Interval, MachineName, KPName, HiddenLegend, StreamName, 
				LastVal, StatAvgVal, StatMaxVal, StatMinVal, @mt
		 FROM dbo.ArcAvgHourlyDataHeader
		  WHERE DataID = @dataid
	END

	INSERT dbo.ArcAvgDailyData (DataID, AvgValue, MinValue, MaxValue, SumValue, CountValue, 
		Time, SQLTime, BiasedTime, ModificationTime)
	 SELECT @dataid, AVG(AvgValue), MIN(MinValue), MAX(MaxValue), SUM(SumValue), SUM(CountValue), 
		worktime, DATEADD(SECOND, worktime, @StartTime), worktime-@biasedtime, @mt
	  FROM dbo.workarchive 
	   GROUP BY worktime

	SELECT @minvalue = MIN(MinValue), @maxvalue = MAX(MaxValue), @avgvalue = AVG(AvgValue) 
	 FROM dbo.ArcAvgDailyData WHERE DataID =@dataid

	UPDATE dbo.ArcAvgDailyDataHeader
	 SET	StatAvgVal = @avgvalue, StatMaxVal = @maxvalue, StatMinVal = @minvalue, ModificationTime = @mt
	  WHERE DataID = @dataid

	DELETE dbo.ArcAvgHourlyData WHERE DataID = @dataid AND Time <= @aggtime 

	FETCH NEXT FROM dataid_cursor INTO @dataid
END
DEALLOCATE dataid_cursor
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


