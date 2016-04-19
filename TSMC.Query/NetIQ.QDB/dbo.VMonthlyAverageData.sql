IF OBJECT_ID ( 'dbo.VMonthlyAverageData', 'V' ) IS NOT NULL
DROP VIEW [dbo].[VMonthlyAverageData]
GO


CREATE View [dbo].[VMonthlyAverageData]
WITH ENCRYPTION
AS 
SELECT DataID, AVG(AvgValue) AvgValue, 
	DATEDIFF(SECOND, '1/1/70 0:0:0', CONVERT(varchar(255), MonthPart)+'/1/'+ CONVERT(varchar(255), YearPart)+ ' 0:0:0') AS Time
 FROM dbo.VDailyAverageData
  GROUP BY DataID, MonthPart, YearPart

UNION

SELECT DataID, AvgValue MonthlyValue, Time AS Time
 FROM dbo.ArcAvgMonthlyData




GO


