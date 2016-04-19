IF OBJECT_ID ( 'dbo.ArchiveMonthly', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[ArchiveMonthly]
GO


CREATE PROCEDURE [dbo].[ArchiveMonthly]
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @sqlnow datetime, @sqltime datetime, @youngest int, @months int
DECLARE @secdiff int, @aggtime int
DECLARE @dataid int, @biasedtime int
DECLARE @mt int
DECLARE @minvalue float, @maxvalue float, @avgvalue float 
DECLARE @monthpart int, @yearpart int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'ArchiveMonthly', @pidx output, @stime output
EXEC master..nq_time @mt out
SELECT @months = val FROM dbo.GlobalPref WHERE name = 'ArcAvgDailyMonthsKept'
IF (@months IS NULL)
	SELECT @months = -6  
ELSE 
	SELECT @months = -1*@months
SELECT @youngest = MAX(Time) FROM dbo.ArcAvgDailyData

DECLARE @StartTime Datetime
SELECT  @StartTime =convert(datetime,'1/1/1970')
SELECT @sqlnow = DATEADD(SECOND, @youngest, @StartTime) 
SELECT @sqltime = DATEADD(month, @months, @sqlnow)
SELECT @secdiff = DATEDIFF(SECOND, @sqltime, @sqlnow)
SELECT @aggtime = @youngest - @secdiff  
SELECT @aggtime = FLOOR(@aggtime/86400)*86400  
IF @aggtime IS NULL
BEGIN
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
END
SELECT @sqltime = DATEADD(SECOND, @aggtime, @StartTime)

SELECT @monthpart = DATEPART (MONTH, @sqltime)
SELECT @yearpart = DATEPART (YEAR, @sqltime)
IF @monthpart = 12 
BEGIN
	SELECT @monthpart = 1
	SELECT @yearpart = @yearpart + 1
END

SELECT @sqltime = CONVERT(VARCHAR(2), @monthpart)+'/1/'+CONVERT(VARCHAR(4),@yearpart)+' 0:0:0'
SELECT @aggtime = DATEDIFF(SECOND, @StartTime, @sqltime) - 1  




CREATE TABLE #dataid (DataID int)
INSERT #dataid (DataID) SELECT DISTINCT DataID FROM dbo.ArcAvgDailyData WHERE Time <= @aggtime

DECLARE dataid_cursor CURSOR FOR 
	SELECT DataID FROM #dataid
OPEN dataid_cursor
FETCH NEXT FROM dataid_cursor INTO @dataid
WHILE (@@FETCH_STATUS = 0)
BEGIN
	SET ROWCOUNT 1 
	SELECT @biasedtime = Time-BiasedTime FROM dbo.ArcAvgDailyData WHERE DataID = @dataid  
	SET ROWCOUNT 0
	DELETE dbo.workarchive
	INSERT dbo.workarchive (worksqltime, MinValue, MaxValue, AvgValue, SumValue, CountValue)
	SELECT CONVERT(VARCHAR(2), DATEPART (MONTH, SQLTime))+'/1/'+CONVERT(VARCHAR(4),DATEPART(YEAR, SQLTime))+' 0:0:0',

		MinValue, MaxValue, AvgValue, SumValue, CountValue
	 FROM dbo.ArcAvgDailyData 
	  WHERE Time <= @aggtime
	  AND DataID = @dataid

	IF NOT EXISTS (SELECT * FROM dbo.ArcAvgMonthlyDataHeader WHERE DataID = @dataid)
	BEGIN  
		INSERT dbo.ArcAvgMonthlyDataHeader (
				DataID, JobID, MCMachineObjID, KPID, StreamID, GraphID, 
				Legend, LogLimit, Color, Style, MaxVal, MinVal, HighWatermark, LowWatermark, 
				Interval, MachineName, KPName, HiddenLegend, StreamName, 
				LastVal, StatAvgVal, StatMaxVal, StatMinVal, ModificationTime)
		SELECT 		DataID, JobID, MCMachineObjID, KPID, StreamID, GraphID, 
				Legend, LogLimit, Color, Style, MaxVal, MinVal, HighWatermark, LowWatermark, 
				Interval, MachineName, KPName, HiddenLegend, StreamName, 
				LastVal, StatAvgVal, StatMaxVal, StatMinVal, @mt
		 FROM dbo.ArcAvgDailyDataHeader
		  WHERE DataID = @dataid
	END

	INSERT dbo.ArcAvgMonthlyData (DataID, AvgValue, MinValue, MaxValue, SumValue, CountValue, 
		Time, SQLTime, BiasedTime, ModificationTime)
	 SELECT @dataid, AVG(AvgValue), MIN(MinValue), MAX(MaxValue), SUM(SumValue), SUM(CountValue), 
		DATEDIFF(SECOND, @StartTime, worksqltime), worksqltime, DATEDIFF(SECOND, @StartTime, worksqltime)-@biasedtime, @mt
	  FROM dbo.workarchive 
	   GROUP BY worksqltime

	SELECT @minvalue = MIN(MinValue), @maxvalue = MAX(MaxValue), @avgvalue = AVG(AvgValue) 
	 FROM dbo.ArcAvgMonthlyData WHERE DataID =@dataid

	UPDATE dbo.ArcAvgMonthlyDataHeader
	 SET	StatAvgVal = @avgvalue, StatMaxVal = @maxvalue, StatMinVal = @minvalue, ModificationTime = @mt
	  WHERE DataID = @dataid

	DELETE dbo.ArcAvgDailyData WHERE DataID = @dataid AND Time <= @aggtime

	FETCH NEXT FROM dataid_cursor INTO @dataid
END
DEALLOCATE dataid_cursor
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


