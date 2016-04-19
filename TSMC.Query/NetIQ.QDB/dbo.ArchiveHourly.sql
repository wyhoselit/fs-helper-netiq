IF OBJECT_ID ( 'dbo.ArchiveHourly', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[ArchiveHourly]
GO


CREATE PROCEDURE [dbo].[ArchiveHourly]
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @sqlnow datetime, @sqltime datetime, @youngest int, @months int
DECLARE @secdiff int, @aggtime int
DECLARE @dataid int, @biasedtime int
DECLARE @mt int
DECLARE @minvalue float, @maxvalue float, @avgvalue float 
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'ArchiveHourly', @pidx output, @stime output
EXEC master..nq_time @mt out
SELECT @months = val FROM dbo.GlobalPref (NOLOCK) WHERE name = 'ArchiveDataMonthsKept'
IF (@months IS NULL)
	SELECT @months = 3
SELECT @months = -1*@months


SET @youngest = @mt
DECLARE @StartTime Datetime
SELECT  @StartTime =convert(datetime,'1/1/1970')

SELECT @sqlnow = DATEADD(SECOND, @youngest, @StartTime) 
SELECT @sqltime = DATEADD(month, @months, @sqlnow)
SELECT @secdiff = DATEDIFF(second, @sqltime, @sqlnow)
SELECT @aggtime = @youngest - @secdiff  
SELECT @aggtime = FLOOR(@aggtime/3600)*3600 - 1 

CREATE TABLE #dataid (DataID int)
INSERT #dataid (DataID) SELECT DISTINCT DataID FROM dbo.ArchiveData (NOLOCK) WHERE Time <= @aggtime


DECLARE dataid_cursor CURSOR FOR 
	SELECT DataID FROM #dataid
OPEN dataid_cursor
FETCH NEXT FROM dataid_cursor INTO @dataid
WHILE (@@FETCH_STATUS = 0)
BEGIN
	SET ROWCOUNT 1 
	SELECT @biasedtime = Time - BiasedTime FROM dbo.ArchiveData (NOLOCK) WHERE DataID = @dataid  
	SET ROWCOUNT 0
	DELETE dbo.workarchive
	INSERT dbo.workarchive (Value, worktime)
	 SELECT Value, FLOOR(Time/3600)*3600  
	  FROM dbo.ArchiveData (NOLOCK) 
	   WHERE Time <= @aggtime
	   AND DataID = @dataid


	IF NOT EXISTS (SELECT * FROM dbo.ArcAvgHourlyDataHeader WHERE DataID = @dataid)
	BEGIN  
		INSERT dbo.ArcAvgHourlyDataHeader (
				DataID, JobID, MCMachineObjID, KPID, StreamID, GraphID, 
				Legend, LogLimit, Color, Style, MaxVal, MinVal, HighWatermark, LowWatermark, 
				Interval, MachineName, KPName, HiddenLegend, StreamName, 
				LastVal, StatAvgVal, StatMaxVal, StatMinVal, ModificationTime)
		SELECT 	DataID, JobID, MCMachineObjID, KPID, StreamID, GraphID, 
				Legend, LogLimit, Color, Style, MaxVal, MinVal, HighWatermark, LowWatermark, 
				Interval, MachineName, KPName, HiddenLegend, StreamName, 
				LastVal, StatAvgVal, StatMaxVal, StatMinVal, @mt
		 FROM dbo.ArchiveDataHeader (NOLOCK) 
		  WHERE DataID = @dataid
	END

	INSERT dbo.ArcAvgHourlyData (DataID, AvgValue, MinValue, MaxValue, SumValue, CountValue, 
		Time, SQLTime, BiasedTime, ModificationTime)
	 SELECT @dataid, AVG(Value), MIN(Value), MAX(Value), SUM(Value), COUNT(Value), 
		worktime, DATEADD(SECOND, worktime, @StartTime), worktime-@biasedtime, @mt

	  FROM dbo.workarchive 
	   GROUP BY worktime

	SELECT @minvalue = MIN(MinValue), @maxvalue = MAX(MaxValue), @avgvalue = AVG(AvgValue) 
	 FROM dbo.ArcAvgHourlyData WHERE DataID =@dataid

	UPDATE dbo.ArcAvgHourlyDataHeader
	 SET	StatAvgVal = @avgvalue, StatMaxVal = @maxvalue, StatMinVal = @minvalue, ModificationTime = @mt
	  WHERE DataID = @dataid

	DELETE dbo.ArchiveData WHERE DataID = @dataid AND Time <= @aggtime 

	FETCH NEXT FROM dataid_cursor INTO @dataid
END
DEALLOCATE dataid_cursor
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


