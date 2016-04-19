IF OBJECT_ID ( 'dbo.task_weekly', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[task_weekly]
GO


CREATE PROCEDURE [dbo].[task_weekly]
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int, @rc int
exec master..nqp_sp_try 'task_weekly', @pidx output, @stime output

DBCC DBREINDEX (Data)
DBCC DBREINDEX (Event)
DBCC DBREINDEX (Job)
DBCC DBREINDEX (Props)
DBCC DBREINDEX (TextPt)

DECLARE @val int
SELECT @val = val FROM dbo.GlobalPref WHERE name = 'ArchiveDataMonthsKept'
IF (@val <> 0)
BEGIN
	EXEC dbo.ArchiveHourly
	EXEC dbo.ArchiveDaily
	IF (DATEPART(DAY,GETDATE()) <=7)  
		EXEC dbo.ArchiveMonthly
	DBCC DBREINDEX (ArchiveData)
END


CREATE TABLE #dataCount (
	DataID int NULL,
	PtCount int NULL
)

INSERT #dataCount(DataID, PtCount)
 SELECT DataID, COUNT(DataID)
  FROM dbo.Data
   GROUP BY DataID

UPDATE dbo.DataHeader
 SET PtCount = B.PtCount
  FROM dbo.DataHeader A, #dataCount B
   WHERE A.DataID = B.DataID



CREATE TABLE #vjobid (
	VirtualJobID int
)

INSERT #vjobid (VirtualJobID)
 SELECT DISTINCT VirtualJobID 
  FROM dbo.Job (NOLOCK)
   WHERE VirtualJobID > 0
   AND VirtualJobID IS NOT NULL
   AND ParentJobID IS NULL

DELETE #vjobid 
 WHERE VirtualJobID IN 
	(SELECT VirtualJobID FROM dbo.VirtualJob A, dbo.MonitoringPolicy B WHERE A.MonitoringPolicyID = B.MonitoringPolicyID)



IF EXISTS (SELECT * FROM #vjobid)
BEGIN
	DELETE dbo.VirtualJob
	 FROM dbo.VirtualJob A, #vjobid B
	  WHERE A.VirtualJobID = B.VirtualJobID 

	UPDATE dbo.Job
	 SET VirtualJobID = 0,
	     Status = Status & 0xBFFFFFFF
	  FROM dbo.Job A, #vjobid B
	   WHERE A.VirtualJobID = B.VirtualJobID
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


