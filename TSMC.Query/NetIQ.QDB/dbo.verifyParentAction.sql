IF OBJECT_ID ( 'dbo.verifyParentAction', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[verifyParentAction]
GO

















CREATE PROCEDURE [dbo].[verifyParentAction]
	@actionid int,
	@caller varchar(255)
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @mt int
DECLARE @dummy int
DECLARE @stime int, @pidx int
DECLARE @myerror int
DECLARE @myrowcount int
DECLARE @parentactionid int
DECLARE @actionname varchar(256)
DECLARE @childactionname varchar(256)
DECLARE @ownerjobid int
DECLARE @childownerjobid int
DECLARE @actionidx int
DECLARE @propid int
DECLARE @childjobswithaction int
DECLARE @bParentAction int
DECLARE @parentjobid int
DECLARE @jobversid int
DECLARE @jobstatus int
DECLARE @childjobversid int
DECLARE @childjobswithactions int
DECLARE @childactions int
DECLARE @childactionid int
DECLARE @childactionidx int
DECLARE @childactionversid int
DECLARE @childactionlocation int
DECLARE @expectedchildactions int

exec master..nq_time @mt out
exec master..nqp_sp_try 'verifyParentAction', @pidx output, @stime output

SELECT  @parentactionid = ParentActionID,
	@actionname = ActionName,
	@ownerjobid = OwnerJobID,
	@actionidx  = ActionIdx,
	@propid     = PropID
	FROM dbo.ActionTmpl
	WHERE ActionID = @actionid
SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
IF (@myerror <> 0)
BEGIN
	RAISERROR('verifyParentAction/%s: Failed to SELECT FROM ActionTmpl for @actionid %d',18,-1,@caller, @actionid) WITH LOG
	EXEC master..nqp_sp_error @pidx
	RETURN -1 
END
IF (@myrowcount <> 1)
BEGIN
	RAISERROR('verifyParentAction/%s: @actionid %d not found. @@ROWCOUNT %d',10,-1,@caller, @actionid, @myrowcount) WITH LOG
	EXEC master..nqp_sp_error @pidx
	RETURN 0 
END



IF (@ownerjobid IS NULL)
BEGIN
	RAISERROR('verifyParentAction/%s: OwnerJobID for parent actionid %d should not be NULL.',
		18,-1,@caller, @actionid) WITH LOG
	EXEC master..nqp_sp_error @pidx
	RETURN -1 
END

IF (@actionidx IS NULL)
BEGIN
	RAISERROR('verifyParentAction/%s: ActionIdx %d for parent actionid %d should not be NULL.',
		18,-1,@caller, @actionidx, @actionid) WITH LOG
	EXEC master..nqp_sp_error @pidx
	RETURN -1 
END

IF (@propid IS NOT NULL)
BEGIN
	RAISERROR('verifyParentAction/%s: PropID for parent actionid %d should be NULL.',
		18,-1,@caller, @actionid) WITH LOG
	EXEC master..nqp_sp_error @pidx
	RETURN -1 
END

IF (@parentactionid IS NOT NULL)
BEGIN
	RAISERROR('verifyParentAction/%s: the ParentActionID %d for parent @actionid %d should be NULL.',
		10,-1,@caller, @parentactionid, @actionid) WITH LOG
	EXEC master..nqp_sp_error @pidx
	RETURN 0
END

IF (@actionname IS NULL)
BEGIN
	RAISERROR('verifyParentAction/%s: ActionName for @actionid %d should not be NULL.',18,-1,@caller, @actionid) WITH LOG
	EXEC master..nqp_sp_error @pidx
	RETURN -1 
END






IF (@ownerjobid IS NULL)
BEGIN
	RAISERROR('verifyParentAction/%s: OwnerJobID for @actionid %d should not be NULL.',18,-1,@caller, @actionid) WITH LOG
	EXEC master..nqp_sp_error @pidx
	RETURN -1 
END


IF NOT EXISTS (SELECT 1 FROM dbo.Job WHERE JobID = @ownerjobid
		AND Status & 0x09000000 = 0x01000000)
BEGIN
	RAISERROR('verifyParentAction/%s: OwnerJobID %d for @actionid %d should exist.',18,-1,@caller, @ownerjobid, @actionid) WITH LOG
	EXEC master..nqp_sp_error @pidx
	RETURN -1 
END


SELECT  @parentjobid = ParentJobID,
	@jobversid = VersID,
	@jobstatus = Status
	FROM dbo.Job
	WHERE JobID = @ownerjobid
	AND Status & 0x08000000 = 0
SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
IF (@myerror <> 0)
BEGIN
	RAISERROR('verifyParentAction/%s: Failed to SELECT FROM Job for @ownerjobid %d',18,-1,@caller, @ownerjobid) WITH LOG
	EXEC master..nqp_sp_error @pidx
	RETURN -1 
END
IF (@myrowcount <> 1)
BEGIN
	RAISERROR('verifyParentAction/%s: Owner Job %d for @actionid %d should exists! @@ROWCOUNT = %d',
		18,-1,@caller, @ownerjobid, @actionid, @myrowcount) WITH LOG
	EXEC master..nqp_sp_error @pidx
	RETURN -1 
END

IF (@parentjobid IS NULL) 
BEGIN
	SET @bParentAction = 1
END
ELSE
BEGIN
	SET @bParentAction = 0
END

CREATE TABLE #childactions (
	ActionID int,
	ActionName varchar(256),
	OwnerJobID int,
	ActionIdx int,
	PropID int,
	ActionLocation int,
	JobVersID int,
	ActionVersID int)
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('verifyParentAction/%s: Fail to create #childactions table!',18,-1,@caller) WITH LOG
	EXEC master..nqp_sp_error @pidx
	RETURN -1 
END

CREATE TABLE #childjobswithaction (JobID int, JobVersID int, Status int)
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('verifyParentAction/%s: Fail to create #childjobswithaction table!',18,-1,@caller) WITH LOG
	EXEC master..nqp_sp_error @pidx
	RETURN -1 
END

DECLARE @strict_scheme int
DECLARE @rc int
EXEC @rc = GetActionScheme @strict_scheme OUT, @ownerjobid, @jobversid
IF (@rc <> 0 OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RETURN -1
END


IF (@bParentAction = 1)
BEGIN
	
	

	
	INSERT INTO #childactions
		SELECT  A.ActionID, A.ActionName, A.OwnerJobID, A.ActionIdx, A.PropID,
			P.ReservedInteger1, 
				
			P.ReservedInteger2, 
				
			S.VersID 
		FROM dbo.Props P, dbo.ActionTmpl A LEFT OUTER JOIN dbo.ActionBaseScript S 
			ON A.ActionID = S.ActionID
		WHERE A.ParentActionID = @actionid
		AND A.PropID = P.PropID
	SELECT @myerror = @@ERROR, @childactions = @@ROWCOUNT
	IF (@myerror <> 0)
	BEGIN
		RAISERROR('verifyParentAction/%s: Failed to SELECT child actions to #childactions for parent @actionid %d',
			18,-1,@caller, @actionid) WITH LOG
		EXEC master..nqp_sp_error @pidx
		RETURN -1 
	END
	

	

	
	SELECT @dummy = 1 FROM #childactions AC, dbo.ActionTmpl AT
		WHERE AC.ActionID = AT.ActionID 
		AND   AT.ParentActionID = @actionid
		AND   NOT EXISTS
			(SELECT 1 FROM dbo.Job J
				WHERE J.JobID = AC.OwnerJobID
				AND J.Status & 0x08000000 = 0)
	SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
	IF (@myerror <> 0)
	BEGIN
		RAISERROR('verifyParentAction/%s: Failed to SELECT FROM #childactions and Job for parent @actionid %d',
			18,-1,@caller, @actionid) WITH LOG
		EXEC master..nqp_sp_error @pidx
		RETURN -1 
	END
	IF (@myrowcount > 0)
	BEGIN
		RAISERROR('verifyParentAction/%s: Some child actions for parent @actionid %d do not have corresponding job!',
			18,-1,@caller, @actionid) WITH LOG
		EXEC master..nqp_sp_error @pidx
		RETURN -1 
	END

	
	SELECT @dummy = 1 FROM #childactions A
		WHERE NOT EXISTS
			(SELECT 1 FROM dbo.Job J
				WHERE J.JobID = A.OwnerJobID
				AND J.Status & 0x01000000 <> 0
				AND J.Status & 0x08000000 = 0)
	SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
	IF (@myerror <> 0)
	BEGIN
		RAISERROR('verifyParentAction/%s: (2) Failed to SELECT FROM #childactions and Job for parent @actionid %d',
			18,-1,@caller, @actionid) WITH LOG
		EXEC master..nqp_sp_error @pidx
		RETURN -1 
	END
	IF (@myrowcount > 0)
	BEGIN
		RAISERROR('verifyParentAction/%s: Some child jobs for parent @actionid %d do not have JOB_HASACTION bit set!',
			18,-1,@caller, @actionid) WITH LOG
		EXEC master..nqp_sp_error @pidx
		RETURN -1 
	END
	
	
	SELECT @dummy = 1 FROM dbo.Job
		WHERE JobID = @ownerjobid
		AND Status & 0x08000000 = 0
		AND Status & 0x01000000 <> 0
	SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
	IF (@myerror <> 0)
	BEGIN
		RAISERROR('verifyParentAction/%s: Failed to SELECT FROM Job for parent @ownerjobid %d',
			18,-1,@caller, @ownerjobid) WITH LOG
		EXEC master..nqp_sp_error @pidx
		RETURN -1 
	END
	IF (@myrowcount <> 1)
	BEGIN
		RAISERROR('verifyParentAction/%s: Job %d for @actionid %d do not have JOB_HASACTION bit set!',
			18,-1,@caller, @ownerjobid, @actionid) WITH LOG
		EXEC master..nqp_sp_error @pidx
		RETURN -1 
	END
	
	
	
	
	
	INSERT INTO #childjobswithaction
		SELECT DISTINCT J.JobID, J.VersID, J.Status
		FROM dbo.Job J, dbo.ActionTmpl A
		WHERE J.ParentJobID = @ownerjobid
		AND J.Status & 0x08000000 = 0
		AND J.JobID = A.OwnerJobID
		AND A.ParentActionID = @actionid
	SELECT @myerror = @@ERROR, @childjobswithaction = @@ROWCOUNT
	IF (@myerror <> 0)
	BEGIN
		RAISERROR('verifyParentAction/%s: Failed to SELECT child jobs to #childjobswithaction for parent @actionid %d',
			18,-1,@caller, @actionid) WITH LOG
		EXEC master..nqp_sp_error @pidx
		RETURN -1 
	END

	


	
	IF (@childjobswithactions <> @childactions)
	BEGIN
		RAISERROR('verifyParentAction/%s: there is child jobs without corresponding action for parent @actionid %d !',
			18,-1,@caller, @actionid) WITH LOG
		EXEC master..nqp_sp_error @pidx
		RETURN -1 
	END

	
	
	
	SELECT @expectedchildactions = COUNT(*)
	FROM dbo.Job J, dbo.ActionTmpl A
	WHERE J.ParentJobID = @ownerjobid
	AND J.Status & 0x08000000 = 0
	AND J.JobID = A.OwnerJobID
	AND A.ParentActionID = @actionid
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('verifyParentAction/%s: Failed to SELECT @expectedchildactions for parent @actionid %d',
			18,-1,@caller, @actionid) WITH LOG
		EXEC master..nqp_sp_error @pidx
		RETURN -1 
	END

	 IF (@expectedchildactions <> @childactions)
	BEGIN
		RAISERROR('verifyParentAction/%s: @expectedchildactions %d is differnt from actual child actions count %d for parent @actionid %d !',
			18,-1,@caller, @expectedchildactions, @childactions, @actionid) WITH LOG
		EXEC master..nqp_sp_error @pidx
		RETURN -1 
	END

	
	SELECT @dummy = 1 FROM #childjobswithaction WHERE Status & 0x01000000 = 0
	SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
	IF (@myerror <> 0)
	BEGIN
		RAISERROR('verifyParentAction/%s: Failed to SELECT 1 FROM #childjobswithaction WHERE Status & 0x01000000 = 0 for @actionid %d',
			18,-1,@caller, @actionid) WITH LOG
		EXEC master..nqp_sp_error @pidx
		RETURN -1 
	END
	IF (@myrowcount <> 0)
	BEGIN
		RAISERROR('verifyParentAction/%s: Some child job does not have JOB_HASACTIION bit set for parent @actionid %d!',
			18,-1,@caller, @actionid) WITH LOG
		EXEC master..nqp_sp_error @pidx
		RETURN -1 
	END

	
	DECLARE @childjobversid_fromProps int
	DECLARE childactions_cursor CURSOR For
	SELECT ActionID FROM #childactions
	OPEN childactions_cursor
	FETCH NEXT FROM childactions_cursor INTO @childactionid
	WHILE (@@FETCH_STATUS = 0)
	BEGIN
		SELECT  @childactionversid = A.ActionVersID,
			@childactionname = A.ActionName,
			@childownerjobid = A.OwnerJobID,
			@childactionidx = A.ActionIdx,
			@childjobversid_fromProps = A.JobVersID,
			@childjobversid = J.VersID,
			@childactionlocation = A.ActionLocation
			FROM #childactions A, dbo.Job J
			WHERE A.OwnerJobID = J.JobID
			AND A.ActionID = @childactionid
		SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
		IF (@myerror <> 0)
		BEGIN
			CLOSE childactions_cursor
			DEALLOCATE childactions_cursor
			RAISERROR('verifyParentAction/%s: Failed to SELECT @childactionversid = A.VersID... for @actionid %d',
				18,-1,@caller, @actionid) WITH LOG
			EXEC master..nqp_sp_error @pidx
			RETURN -1 
		END
		IF (@myrowcount <> 1)
		BEGIN
			
			CLOSE childactions_cursor
			DEALLOCATE childactions_cursor
			RAISERROR('verifyParentAction/%s: Some child action is not in #childjobswithaction for parent @actionid %d!',
				18,-1,@caller, @actionid) WITH LOG
			EXEC master..nqp_sp_error @pidx
			RETURN -1 
		END

		IF (@childownerjobid IS NULL)
		BEGIN
			CLOSE childactions_cursor
			DEALLOCATE childactions_cursor
			RAISERROR('verifyParentAction/%s: @childownerjobid is NULL for child actionid %d parent @actionid %d!',
				18,-1,@caller, @childactionid, @actionid) WITH LOG
			EXEC master..nqp_sp_error @pidx
			RETURN -1 
		END

		IF (@childjobversid_fromProps IS NOT NULL) 
		BEGIN
			IF (@childactionname <> @actionname)
			BEGIN
				CLOSE childactions_cursor
				DEALLOCATE childactions_cursor
				RAISERROR('verifyParentAction/%s: Actionname %s of child action %d is <> ActionName %d for parent @actionid %d!',
					18,-1,@caller, @childactionname, @childactionid, @actionname, @actionid) WITH LOG
				EXEC master..nqp_sp_error @pidx
				RETURN -1 
			END

			
			IF (@childactionidx <> @actionidx)
			BEGIN
				CLOSE childactions_cursor
				DEALLOCATE childactions_cursor
				RAISERROR('verifyParentAction/%s: ActionIdx %d of child action %d is <> ActionIdx %d for parent @actionid %d!',
					18,-1,@caller, @childactionidx, @childactionid, @actionidx, @actionid) WITH LOG
				EXEC master..nqp_sp_error @pidx
				RETURN -1 
			END

		END

		IF (@childjobversid_fromProps IS NOT NULL AND @childjobversid_fromProps <> @childjobversid)
		BEGIN
			CLOSE childactions_cursor
			DEALLOCATE childactions_cursor
			RAISERROR('verifyParentAction/%s: child versid from Props table is different from job table for child actionid %d parent @actionid %d!',
				18,-1,@caller, @childactionid, @actionid) WITH LOG
			EXEC master..nqp_sp_error @pidx
			RETURN -1 
		END

		IF (@childactionversid IS NULL)
		BEGIN
			CLOSE childactions_cursor
			DEALLOCATE childactions_cursor
			RAISERROR('verifyParentAction/%s: Some child action does not have basescript for parent @actionid %d!',
				18,-1,@caller, @actionid) WITH LOG
			EXEC master..nqp_sp_error @pidx
			RETURN -1 
		END

		IF (@childjobversid <> 0x4)
		BEGIN
			IF (@childjobversid <> @childactionversid)
			BEGIN
				CLOSE childactions_cursor
				DEALLOCATE childactions_cursor
				RAISERROR('verifyParentAction/%s: @childactionversid %d should = @childjobversid %d for parent @actionid %d!',
					18,-1,@caller, @childactionversid, @childjobversid, @actionid) WITH LOG
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
		ELSE 
		BEGIN
			
			IF (@childactionlocation = 0x1) 
			BEGIN
				IF (@childactionversid <> 0x2)
				BEGIN
					CLOSE childactions_cursor
					DEALLOCATE childactions_cursor
					RAISERROR('verifyParentAction/%s: @childactionversid %d is expected to be 0x2 for child @actionid %d!',
						18,-1,@caller, @childactionversid, @childactionid) WITH LOG
					EXEC master..nqp_sp_error @pidx
					RETURN -1 
				END

			END
			ELSE IF (@childactionlocation = 0x2) 
			BEGIN
				IF (@childactionversid <> 0x4)
				BEGIN
					CLOSE childactions_cursor
					DEALLOCATE childactions_cursor
					RAISERROR('verifyParentAction/%s: @childactionversid %d is expected to be 0x4 for child @actionid %d!',
						18,-1,@caller, @childactionversid, @childactionid) WITH LOG
					EXEC master..nqp_sp_error @pidx
					RETURN -1
				END
			END IF (@childactionlocation IS NULL) 
			BEGIN
				RAISERROR('verifyParentAction/%s: @childactionlocation is NULL for child @actionid %d!',
					10,-1,@caller, @childactionversid, @childactionid) WITH LOG
			END
		END
		FETCH NEXT FROM childactions_cursor INTO @childactionid
	END
	CLOSE childactions_cursor
	DEALLOCATE childactions_cursor

	
	
	
	
	
	SELECT @dummy = 1 FROM #childactions AC, dbo.ActionTmpl AT
		WHERE AC.ActionID = AT.ActionID 
		AND   AT.ParentActionID = @actionid
		AND   NOT EXISTS
			(SELECT 1 FROM dbo.ActionParentProperty PP
			WHERE PP.ActionID = @actionid 
			AND   AC.PropID = PP.PropID 
				
			AND   PP.VersID = AC.ActionVersID)
	SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
	IF (@myerror <> 0)
	BEGIN
		RAISERROR('verifyParentAction/%s: Failed to SELECT 1 FROM #childaction C ... for @actionid %d',
			18,-1,@caller, @actionid) WITH LOG
		EXEC master..nqp_sp_error @pidx
		RETURN -1 
	END
	IF (@myrowcount <> 0)
	BEGIN
		RAISERROR('verifyParentAction/%s: Some child action versid is not in ActionParentProperty for parent @actionid %d!',
			18,-1,@caller, @actionid) WITH LOG
		EXEC master..nqp_sp_error @pidx
		RETURN -1 
	END

	
        
	SELECT @dummy = 1 FROM dbo.ActionParentProperty PP1 WHERE 1 <
		(SELECT COUNT(*) FROM dbo.ActionParentProperty PP2
		WHERE PP1.ActionID = PP2.ActionID
		AND PP2.ActionID = @actionid)
	SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
	IF (@myerror <> 0)
	BEGIN
		RAISERROR('verifyParentAction/%s: Failed to SELECT 1 FROM dbo.ActionParentProperty PP1 WHERE 1 < ... for @actionid %d',
			18,-1,@caller, @actionid) WITH LOG
		EXEC master..nqp_sp_error @pidx
		RETURN -1 
	END
	IF (@myrowcount <> 0)
	BEGIN
		IF (@strict_scheme = 1)
		BEGIN
			RAISERROR('verifyParentAction/%s: More than 1 action versid is in ActionParentProperty for parent @actionid %d!',
				10,-1,@caller, @actionid) WITH LOG
			
			
		END
	END
	
	
	SELECT @dummy = 1 FROM dbo.ActionParentProperty APP 
		WHERE APP.ActionID = @actionid
		AND   NOT EXISTS
		(SELECT 1 FROM dbo.Props P
		WHERE APP.ActionID = @actionid AND APP.PropID = P.PropID)
	SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
	IF (@myerror <> 0)
	BEGIN
		RAISERROR('verifyParentAction/%s: (4) Failed to SELECT 1 FROM dbo.ActionParentProperty ... for @actionid %d',
			18,-1,@caller, @actionid) WITH LOG
		EXEC master..nqp_sp_error @pidx
		RETURN -1 
	END
	IF (@myrowcount <> 0)
	BEGIN
		RAISERROR('verifyParentAction/%s: Some Property in ActionParentProperty is not in Props table for parent @actionid %d!',
			18,-1,@caller, @actionid) WITH LOG
		EXEC master..nqp_sp_error @pidx
		RETURN -1 
	END

	
	SELECT @dummy = 1 FROM #childactions CA WHERE NOT EXISTS
		(SELECT 1 FROM dbo.Props P
		WHERE CA.PropID = P.PropID)
	SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
	IF (@myerror <> 0)
	BEGIN
		RAISERROR('verifyParentAction/%s: (5) Failed to SELECT 1 FROM #childactions ... for @actionid %d',
			18,-1,@caller, @actionid) WITH LOG
		EXEC master..nqp_sp_error @pidx
		RETURN -1 
	END
	IF (@myrowcount <> 0)
	BEGIN
		RAISERROR('verifyParentAction/%s: Some Property in #childactions table is not in Props table for parent @actionid %d!',
			18,-1,@caller, @actionid) WITH LOG
		EXEC master..nqp_sp_error @pidx
		RETURN -1 
	END

	
	
	SELECT @dummy = 1 FROM #childactions CA WHERE NOT EXISTS
		(SELECT 1 FROM dbo.ActionBaseScript S
		WHERE CA.ActionID = S.ActionID AND CA.ActionVersID = S.VersID)
	SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
	IF (@myerror <> 0)
	BEGIN
		RAISERROR('verifyParentAction/%s: (6) Failed to SELECT 1 FROM #childactions ... for @actionid %d',
			18,-1,@caller, @actionid) WITH LOG
		EXEC master..nqp_sp_error @pidx
		RETURN -1 
	END
	IF (@myrowcount <> 0)
	BEGIN
		RAISERROR('verifyParentAction/%s: Some versid in #childactions table is not in ActionBaseScript table for parent @actionid %d!',
			18,-1,@caller, @actionid) WITH LOG
		EXEC master..nqp_sp_error @pidx
		RETURN -1 
	END

	
	SELECT @dummy = 1 FROM dbo.ActionBaseScript S, dbo.ActionTmpl AT 
		WHERE S.ActionID = AT.ActionID
		AND AT.ParentActionID = @actionid
		AND NOT EXISTS
		(SELECT 1 FROM #childactions CA
		WHERE CA.ActionID = S.ActionID AND CA.ActionVersID = S.VersID)
	SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
	IF (@myerror <> 0)
	BEGIN
		RAISERROR('verifyParentAction/%s: (6) Failed to SELECT 1 FROM dbo.ActionBaseScript S, dbo.ActionTmpl AT ... for @actionid %d',
			18,-1,@caller, @actionid) WITH LOG
		EXEC master..nqp_sp_error @pidx
		RETURN -1 
	END
	IF (@myrowcount <> 0)
	BEGIN
		RAISERROR('verifyParentAction/%s: Some versid in ActionBaseScript table is not in #childactions table for parent @actionid %d!',
			18,-1,@caller, @actionid) WITH LOG
		EXEC master..nqp_sp_error @pidx
		RETURN -1 
	END
	
END


exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


