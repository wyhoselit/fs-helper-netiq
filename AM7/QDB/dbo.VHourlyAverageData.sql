IF OBJECT_ID ( 'dbo.VHourlyAverageData', 'V' ) IS NOT NULL
DROP VIEW [dbo].[VHourlyAverageData]
GO


CREATE View dbo.[VHourlyAverageData]
WITH ENCRYPTION
AS 
SELECT DataID, AVG(Value) AvgValue, FLOOR(Time / 3600) * 3600 AS Time
 FROM dbo.ArchiveData
  GROUP BY DataID, FLOOR(Time / 3600) * 3600

UNION

SELECT DataID, AvgValue AvgValue, Time
 FROM dbo.ArcAvgHourlyData
  


GO


