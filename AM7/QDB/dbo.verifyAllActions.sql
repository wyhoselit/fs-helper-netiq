IF OBJECT_ID ( 'dbo.verifyAllActions', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[verifyAllActions]
GO








CREATE PROCEDURE [dbo].[verifyAllActions]
	@caller varchar(255)
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @parentactionid int
DECLARE @rc int
DECLARE @jobid int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'verifyAllActions', @pidx output, @stime output



DECLARE actionjob_cursor CURSOR FOR
	SELECT DISTINCT JobID 
	FROM dbo.Job
	WHERE Status & 0x09000000 = 0x01000000

OPEN actionjob_cursor
IF (@@ERROR <> 0)
BEGIN
	DEALLOCATE actionjob_cursor
	exec master..nqp_sp_error @pidx
	RAISERROR('verifyAllActions/%s: Error in opening actionjob_cursor', 10, -1, @caller)
	RETURN 0
END
FETCH NEXT FROM actionjob_cursor INTO @jobid
WHILE (@@FETCH_STATUS = 0)
BEGIN
	IF NOT EXISTS (SELECT 1 FROM dbo.ActionTmpl
			WHERE OwnerJobID = @jobid)
	BEGIN
		RAISERROR('verifyAllActions: Missing action for Job %d',
			10, -1, @jobid)
	END
	FETCH NEXT FROM actionjob_cursor INTO @jobid
END
DEALLOCATE actionjob_cursor

CREATE TABLE #actionids (ActionID int)
INSERT INTO #actionids
SELECT ActionID 
	FROM dbo.ActionParentProperty
UNION
SELECT DISTINCT ParentActionID
	FROM dbo.ActionTmpl
	WHERE ParentActionID IS NOT NULL

DECLARE parentaction_cursor CURSOR FOR
	SELECT DISTINCT ActionID 
	FROM #actionids

OPEN parentaction_cursor
IF (@@ERROR <> 0)
BEGIN
	DEALLOCATE parentaction_cursor
	exec master..nqp_sp_error @pidx
	RAISERROR('verifyAllActions/%s: Error in opening parentaction_cursor', 10, -1, @caller)
	RETURN 0
END
FETCH NEXT FROM parentaction_cursor INTO @parentactionid
WHILE (@@FETCH_STATUS = 0)
BEGIN
	EXEC @rc = dbo.verifyParentAction @parentactionid, 'verifyAllActions'
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		
		
		RAISERROR('verifyAllActions: Error executing verifyParentAction for @parentactionid %d',
			10, -1, @parentactionid)
		
	END
	FETCH NEXT FROM parentaction_cursor INTO @parentactionid
END
DEALLOCATE parentaction_cursor


DECLARE @ochildactionid int
DECLARE @parentjobid int
DECLARE ochildaction_cursor CURSOR FOR
        SELECT DISTINCT ActionID
	        FROM dbo.ActionTmpl A
	        WHERE A.ParentActionID IS NULL
	        AND NOT EXISTS (SELECT 1 FROM dbo.ActionParentProperty P
		        WHERE P.ActionID = A.ActionID)
OPEN ochildaction_cursor
FETCH NEXT FROM ochildaction_cursor INTO @ochildactionid
WHILE (@@FETCH_STATUS = 0)
BEGIN
	
	SELECT @parentjobid = J.JobID FROM dbo.ActionTmpl A, dbo.Job J
		WHERE A.ActionID = @ochildactionid
		AND A.OwnerJobID = J.JobID
		AND J.Status & 0x08000000 = 0
		AND J.ParentJobID IS NULL
	IF (@@ROWCOUNT <> 0)
	BEGIN
		RAISERROR('verifyAllActions: Dangling parent action %d for Parent Job %d',
			10, -1, @ochildactionid, @parentjobid)
		FETCH NEXT FROM ochildaction_cursor INTO @ochildactionid
		CONTINUE
	END

	EXEC @rc = dbo.verifyChildAction @ochildactionid, 'verifyAllActions'
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		RAISERROR('verifyAllActions: Error executing verifyChildAction for @ochildactionid %d',
			10, -1, @ochildactionid)
	END
	FETCH NEXT FROM ochildaction_cursor INTO @ochildactionid
END
DEALLOCATE ochildaction_cursor

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


