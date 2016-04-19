IF OBJECT_ID ( 'dbo.ResetEventAndJobCount', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[ResetEventAndJobCount]
GO


CREATE PROCEDURE [dbo].[ResetEventAndJobCount]
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @mt int
exec master..nq_time @mt out

DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'ResetEventAndJobCount', @pidx output, @stime output

IF NOT EXISTS (SELECT tabid FROM dbo.modtime WHERE tabid = 22)
BEGIN
	INSERT dbo.modtime (tabid, ins_upt, del, id)
	 VALUES (22,0,0,1)
	
	
END
DECLARE @doEvent int, @doJob int, @timeJob int, @timeEvent int
SELECT @timeJob = ins_upt , @timeEvent = del FROM dbo.modtime where tabid = 22

IF (@timeJob <= (SELECT ins_upt FROM dbo.modtime where tabid = 1)) OR (@timeJob <= (SELECT del FROM dbo.modtime where tabid = 1)) 
	SET @doJob = 1
ELSE
	SET @doJob = 0

IF (@timeEvent <= (SELECT ins_upt FROM dbo.modtime where tabid = 2)) OR (@timeJob <= (SELECT del FROM dbo.modtime where tabid = 2)) 
	SET @doEvent = 1
ELSE
	SET @doEvent = 0
IF (@doJob = 0) AND (@doEvent= 0)
BEGIN
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
END

CREATE TABLE #job (
	ObjID int NOT NULL,
	JobCount int NOT NULL DEFAULT(0)
)
CREATE TABLE #event (
	ObjID int NOT NULL,
	C1EventCount int NOT NULL DEFAULT (0),
	C2EventCount int NOT NULL DEFAULT (0),
	C3EventCount int NOT NULL DEFAULT (0),
	C4EventCount int NOT NULL DEFAULT (0)
)
DECLARE @c1min int, @c1max int, @c2min int, @c2max int, @c3min int, @c3max int, @c4min int, @c4max int

IF (@doJob = 1)
BEGIN
	INSERT #job (ObjID, JobCount)
	 SELECT B.TargetObjID ObjID, COUNT(A.JobID) JobCount
	  FROM dbo.Job A, dbo.JobObject B
	   WHERE A.Status&0x08000001 = 1  
	   AND A.ParentJobID IS NOT NULL
	   AND A.JobID = B.JobID
	   AND B.Status&0x08000000 = 0
	    GROUP BY B.TargetObjID
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RETURN 0	
	END
	
	UPDATE dbo.Object
	 SET JobCount = 0
	  FROM dbo.Object 
	   WHERE JobCount > 0
	   AND ObjID NOT IN (SELECT ObjID FROM #job)
	
	UPDATE dbo.Object
	 SET JobCount = B.JobCount
	  FROM dbo.Object A, #job B
	   WHERE A.ObjID = B.ObjID
	   AND A.JobCount <> B.JobCount

	UPDATE dbo.modtime 
	 SET ins_upt = @mt - 2
	  WHERE tabid = 22 
END

IF (@doEvent = 1)
BEGIN
	EXEC dbo.GetGlobalSeverity @c1min out,@c1max out, @c2min out, @c2max out, @c3min out,@c3max out, @c4min out, @c4max out
	INSERT #event (ObjID, C1EventCount, C2EventCount, C3EventCount, C4EventCount)
	 SELECT ObjID, 
		SUM(CASE WHEN Severity BETWEEN @c1min AND @c1max THEN Occurrence ELSE 0 END) C1EventCount,
		SUM(CASE WHEN Severity BETWEEN @c2min AND @c2max THEN Occurrence ELSE 0 END) C2EventCount,
		SUM(CASE WHEN Severity BETWEEN @c3min AND @c3max THEN Occurrence ELSE 0 END) C3EventCount,
		SUM(CASE WHEN Severity BETWEEN @c4min AND @c4max THEN Occurrence ELSE 0 END) C4EventCount
	  FROM dbo.Event
	   WHERE Status&0x80000000 = 0  
	   AND Status&0xF = 0  
	   AND ParentEventID IS NOT NULL
	    GROUP BY ObjID
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RETURN 0	
	END
	  
	UPDATE dbo.Object
	 SET C1EventCount = 0, C2EventCount = 0, C3EventCount = 0, C4EventCount = 0
	  FROM dbo.Object 
	   WHERE (C1EventCount > 0 or C2EventCount > 0 or C3EventCount > 0 or C4EventCount > 0)
	   AND ObjID NOT IN (SELECT ObjID FROM #event)
	
	UPDATE dbo.Object
	 SET C1EventCount = B.C1EventCount, C2EventCount = B.C2EventCount, C3EventCount = B.C3EventCount, C4EventCount = B.C4EventCount
	  FROM dbo.Object A, #event B
	   WHERE A.ObjID = B.ObjID
	   AND (
		(A.C1EventCount <> B.C1EventCount)
		or (A.C2EventCount <> B.C2EventCount)
		or (A.C3EventCount <> B.C3EventCount)
		or (A.C4EventCount <> B.C4EventCount)
		)

	UPDATE dbo.modtime 
	 SET del = @mt - 2
	  WHERE tabid = 22 
END
DROP TABLE #job
DROP TABLE #event

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


