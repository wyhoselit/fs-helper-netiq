SELECT MIN(StartTime) AS Time, count(*) as Total From
[dbo].[CreateEventWithRPCCompleted]
where EventClass = 11
GROUP BY
DATEPART(YEAR, StartTime),
DATEPART(MONTH, StartTime),
DATEPART(DAY,StartTime),
DATEPART(HOUR, StartTime)
--,(DATEPART(MINUTE, StartTime) / 10)
order by Time
;

SELECT MIN(StartTime) AS Time, count(*) as Total From
[dbo].[QDBCreateEventTest]
where EventClass = 11
GROUP BY
DATEPART(YEAR, StartTime),
DATEPART(MONTH, StartTime),
DATEPART(DAY,StartTime),
DATEPART(HOUR, StartTime)
--,(DATEPART(MINUTE, StartTime) / 10)
order by Time

