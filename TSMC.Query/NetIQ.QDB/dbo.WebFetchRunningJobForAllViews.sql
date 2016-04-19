IF OBJECT_ID ( 'dbo.WebFetchRunningJobForAllViews', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[WebFetchRunningJobForAllViews]
GO


CREATE PROCEDURE [dbo].[WebFetchRunningJobForAllViews]
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @mt int, @stime int, @pidx int, @oldmodtime int, @test1mt int, @test2mt int, @rc int

Exec @rc = dbo.set_parentjobcount 
IF (@@error <> 0 Or @rc <> 0 Or @rc IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchRunningJobForAllViews: set_parentjobcount', 18, -1)
	RETURN -1
END
CREATE TABLE #tempJob (
	ViewID int NOT NULL,
	JobID int NOT NULL,
	FlagRunning int NOT NULL DEFAULT (0)
)
SELECT @rc = ViewID FROM dbo.WebRunningJobForView (NOLOCK)
EXEC master..nq_time @mt output
EXEC master..nqp_sp_try 'WebFetchRunningJobForView', @pidx output, @stime output
SET ROWCOUNT 1
SELECT @oldmodtime = ModificationTime 
 FROM dbo.WebRunningJobForView (NOLOCK)
SET ROWCOUNT 0
IF (@oldmodtime IS NOT NULL)
BEGIN	
	SELECT @test1mt = MAX(ins_upt) 
	 FROM dbo.modtime (NOLOCK)
	  WHERE id = 1 
	   OR id = 16
	IF (@test1mt <= @oldmodtime)
	BEGIN
		SELECT @test1mt = MAX(del) 
		 FROM dbo.modtime (NOLOCK)
		  WHERE id = 1 
		   OR id = 16
		IF (@test1mt <= @oldmodtime)
		BEGIN
			GOTO selectOutLabel
		END
	END
END
INSERT #tempJob (ViewID, JobID, FlagRunning)
 SELECT DISTINCT A.ViewID, ISNULL(B.JobID,-1), 0
  FROM dbo.ViewHierarchy A (NOLOCK) LEFT JOIN dbo.JobObject B (NOLOCK)
   ON A.ObjID = B.TargetObjID
IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebRunningJobForView: Failed to insert into #tempJob', 18, -1)
	RETURN -1
END
UPDATE #tempJob
 SET FlagRunning = 1
  FROM #tempJob A, dbo.Job B (NOLOCK)
   WHERE A.JobID = B.JobID
   AND B.Status & 0x08000000 = 0 
   AND B.ParentJobID IS NOT NULL
   AND B.Status & 0x1 = 0x1
IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebRunningJobForView: Failed to update #tempJob with FlagRunning', 18, -1)
	RETURN -1
END
DELETE dbo.WebRunningJobForView
IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebRunningJobForView: Failed to delete WebRunningJobForView', 18, -1)
	RETURN -1
END

CREATE TABLE #tempResults (
	ViewID int NOT NULL,
	RunningJobCount int NOT NULL DEFAULT (0),
	ModificationTime int NOT NULL
)
INSERT #tempResults (ViewID, RunningJobCount, ModificationTime)
 SELECT ViewID, SUM(FlagRunning), @mt
  FROM #tempJob
   GROUP BY ViewID

DELETE FROM WebRunningJobForView
 WHERE ViewID not in (SELECT ViewID from #tempResults)

UPDATE WebRunningJobForView
 SET RunningJobCount = t.RunningJobCount,
  ModificationTime = t.ModificationTime
  FROM #tempResults t
  WHERE WebRunningJobForView.ViewID = t.ViewID

INSERT dbo.WebRunningJobForView (ViewID, RunningJobCount, ModificationTime)
 SELECT ViewID, RunningJobCount, ModificationTime
  FROM #tempResults t
  WHERE t.ViewID not in (SELECT ViewID from WebRunningJobForView)






IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebRunningJobForView: Failed to insert into WebRunningJobForView', 18, -1)
	RETURN -1
END
selectOutLabel:
SELECT ViewID, RunningJobCount
 FROM dbo.WebRunningJobForView (NOLOCK)
IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebRunningJobForView: Failed to SELEC TOUT WebRunningJobForView', 18, -1)
	RETURN -1
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


