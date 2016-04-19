IF OBJECT_ID ( 'dbo.JobSnapshotHistory', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[JobSnapshotHistory]
GO


CREATE PROCEDURE [dbo].[JobSnapshotHistory] @jobid int, @newTextPtID int OUTPUT, @message varchar(255)
WITH ENCRYPTION
AS

SET NOCOUNT ON

DECLARE @textPtID TABLE (id int NOT NULL IDENTITY (1,1), XMLPt INT NOT NULL, isParameter bit NOT NULL DEFAULT (0))
DECLARE @actionTextPtID TABLE (ActionIdx int NOT NULL, ActionName varchar(256) NOT NULL, ParameterXMLPt INT NOT NULL)
DECLARE @actionParameterXMLPt int, @actionName varchar(256), @actionIdx int
DECLARE @actionTag varchar(255)

DECLARE @textPointerID int
DECLARE @maxversid int
DECLARE @textptr binary (16), @origPtr binary (16), @datalength int, @appendLen int
DECLARE @isParameter bit
DECLARE @xmlText varchar(8000)

DECLARE @scheduleXMLPt int, @parameterXMLPt int, @advanceXMLPt int, @actionDefXMLPt int, @actionXMLPt int
DECLARE @parentJobID int, @versid int
DECLARE @ksname VARCHAR(256), @status int, @buildid varchar(255), @sourceid int
DECLARE @mt int
DECLARE @stime int, @pidx int


DECLARE @isChildJob bit, @rc int
DECLARE @retval int

EXEC @rc = dbo.GetGlobalPref 28 , @retval output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	RAISERROR('JobSnapshotHistory: failed dbo.GetGlobalPref 28 for JobHistory for jobid %d', 18, -1, @jobid)
	RETURN -1
END
IF (@retval = 0)
BEGIN
	SET @newTextPtID = -1
	RETURN 0
END
exec master..nqp_sp_try 'JobSnapshotHistory', @pidx output, @stime output
EXEC master..nq_time @mt out


BEGIN TRANSACTION JobSnapshotHistory 
SAVE TRANSACTION JobSnapshotHistory 

SELECT @isChildJob = CASE WHEN ParentJobID IS NULL THEN 0 ELSE 1 END,
	@ksname = KSName, @buildid = BuildID, @sourceid = SourceID
	FROM dbo.Job (NOLOCK)
	WHERE JobID = @jobid
IF ((@@ERROR<>0) OR (@@ROWCOUNT<>1))
BEGIN
	ROLLBACK TRANSACTION JobSnapshotHistory
	COMMIT TRANSACTION JobSnapshotHistory
	exec master..nqp_sp_error @pidx
	RAISERROR('JobSnapshotHistory: failed to set @isChildJob for jobid %d', 18, -1, @jobid)
	RETURN -1
END

IF (@isChildJob = 1)
BEGIN
	SELECT 	@versid = VersID, @parentJobID = ParentJobID, @scheduleXMLPt = ScheduleXMLPt, 
		@parameterXMLPt = ParameterXMLPt, @advanceXMLPt = AdvanceXMLPt, 
		@actionDefXMLPt = ActionDefXMLPt
		FROM dbo.Job A (NOLOCK), dbo.Props B (NOLOCK)
		WHERE A.JobID = @jobid
		AND B.PropID = A.PropID 
	IF ((@@ERROR<>0) OR (@@ROWCOUNT<>1))
	BEGIN
		ROLLBACK TRANSACTION JobSnapshotHistory
		COMMIT TRANSACTION JobSnapshotHistory
		exec master..nqp_sp_error @pidx
		RAISERROR('JobSnapshotHistory: failed to set @versid + misc for jobid %d', 18, -1, @jobid)
		RETURN -1
	END

	INSERT @textPtID (XMLPt) VALUES (@scheduleXMLPt)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION JobSnapshotHistory
		COMMIT TRANSACTION JobSnapshotHistory
		exec master..nqp_sp_error @pidx
		RAISERROR('JobSnapshotHistory: failed to insert @scheduleXMLPt for jobid %d', 18, -1, @jobid)
		RETURN -1
	END

	INSERT @textPtID (XMLPt, isParameter) VALUES (@parameterXMLPt, 1)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION JobSnapshotHistory
		COMMIT TRANSACTION JobSnapshotHistory
		exec master..nqp_sp_error @pidx
		RAISERROR('JobSnapshotHistory: failed to insert @parameterXMLPt for jobid %d', 18, -1, @jobid)
		RETURN -1
	END

	INSERT @textPtID (XMLPt) VALUES (@advanceXMLPt)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION JobSnapshotHistory
		COMMIT TRANSACTION JobSnapshotHistory
		exec master..nqp_sp_error @pidx
		RAISERROR('JobSnapshotHistory: failed to insert @advanceXMLPt for jobid %d', 18, -1, @jobid)
		RETURN -1
	END

	INSERT @textPtID (XMLPt) VALUES (@actionDefXMLPt)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION JobSnapshotHistory
		COMMIT TRANSACTION JobSnapshotHistory
		exec master..nqp_sp_error @pidx
		RAISERROR('JobSnapshotHistory: failed to insert @actionDefXMLPt for jobid %d', 18, -1, @jobid)
		RETURN -1
	END

	INSERT @actionTextPtID (ActionIdx, ActionName, ParameterXMLPt)
		SELECT ActionIdx, ActionName, ParameterXMLPt
		FROM dbo.ActionTmpl A (NOLOCK), dbo.Props B (NOLOCK)
		WHERE A.OwnerJobID = @jobid
		AND A.PropID = B.PropID
		ORDER BY A.ActionID
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION JobSnapshotHistory
		COMMIT TRANSACTION JobSnapshotHistory
		exec master..nqp_sp_error @pidx
		RAISERROR('JobSnapshotHistory: failed to insert rows to @actionTextPtID for jobid %d', 18, -1, @jobid)
		RETURN -1
	END

END
ELSE  
BEGIN
	SELECT @maxversid = MAX(VersID) 
		FROM dbo.ParentJobProperty (NOLOCK) 
		WHERE JobID = @jobid
	IF ((@@ERROR<>0) OR (@@ROWCOUNT<>1))
	BEGIN
		ROLLBACK TRANSACTION JobSnapshotHistory
		COMMIT TRANSACTION JobSnapshotHistory
		exec master..nqp_sp_error @pidx
		RAISERROR('JobSnapshotHistory: failed to set @maxversid for pjobid %d', 18, -1, @jobid)
		RETURN -1
	END
	SET @versid = @maxversid

	SELECT @scheduleXMLPt = ScheduleXMLPt, @parameterXMLPt = ParameterXMLPt, @advanceXMLPt = AdvanceXMLPt, @actionDefXMLPt = ActionDefXMLPt
		FROM dbo.ParentJobProperty A (NOLOCK), dbo.Props B (NOLOCK)
		WHERE A.JobID = @jobid
		AND B.PropID = A.PropID 
		AND A.VersID = @maxversid
	IF ((@@ERROR<>0) OR (@@ROWCOUNT<>1))
	BEGIN
		ROLLBACK TRANSACTION JobSnapshotHistory
		COMMIT TRANSACTION JobSnapshotHistory
		exec master..nqp_sp_error @pidx
		RAISERROR('JobSnapshotHistory: failed to set @scheduleXMLPt + misc for pjobid %d', 18, -1, @jobid)
		RETURN -1
	END

	INSERT @textPtID (XMLPt) VALUES (@scheduleXMLPt)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION JobSnapshotHistory
		COMMIT TRANSACTION JobSnapshotHistory
		exec master..nqp_sp_error @pidx
		RAISERROR('JobSnapshotHistory: failed to insert @scheduleXMLPt for pjobid %d', 18, -1, @jobid)
		RETURN -1
	END

	INSERT @textPtID (XMLPt) VALUES (@parameterXMLPt)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION JobSnapshotHistory
		COMMIT TRANSACTION JobSnapshotHistory
		exec master..nqp_sp_error @pidx
		RAISERROR('JobSnapshotHistory: failed to insert @parameterXMLPt for pjobid %d', 18, -1, @jobid)
		RETURN -1
	END

	INSERT @textPtID (XMLPt) VALUES (@advanceXMLPt)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION JobSnapshotHistory
		COMMIT TRANSACTION JobSnapshotHistory
		exec master..nqp_sp_error @pidx
		RAISERROR('JobSnapshotHistory: failed to insert @advanceXMLPt for pjobid %d', 18, -1, @jobid)
		RETURN -1
	END

	INSERT @textPtID (XMLPt) VALUES (@actionDefXMLPt)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION JobSnapshotHistory
		COMMIT TRANSACTION JobSnapshotHistory
		exec master..nqp_sp_error @pidx
		RAISERROR('JobSnapshotHistory: failed to insert @actionDefXMLPt for pjobid %d', 18, -1, @jobid)
		RETURN -1
	END

	INSERT @actionTextPtID (ActionIdx, ActionName, ParameterXMLPt)
		SELECT ActionIdx, ActionName, ParameterXMLPt
		FROM dbo.ActionParentProperty A (NOLOCK), dbo.Props B (NOLOCK), dbo.ActionTmpl C (NOLOCK)
		WHERE C.OwnerJobID = @jobid
		AND A.ActionID = C.ActionID
		AND A.VersID = @maxversid
		AND A.PropID = B.PropID
		ORDER BY C.ActionID
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION JobSnapshotHistory
		COMMIT TRANSACTION JobSnapshotHistory
		exec master..nqp_sp_error @pidx
		RAISERROR('JobSnapshotHistory: failed to insert rows into @actionTextPtID for pjobid %d', 18, -1, @jobid)
		RETURN -1
	END

END


INSERT	dbo.TextPt (CreateTime, ModificationTime, TextField)
	VALUES (@mt, @mt, '<JobSnapshot>' )
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION JobSnapshotHistory
	COMMIT TRANSACTION JobSnapshotHistory
	exec master..nqp_sp_error @pidx
	RAISERROR('JobSnapshotHistory: failed to insert row into TextPt table for jobid %d', 18, -1, @jobid)
	RETURN -1
END

SET @newTextPtID = @@IDENTITY

SELECT @origPtr = TEXTPTR(TextField), @datalength = DATALENGTH(TextField)
	FROM dbo.TextPt (NOLOCK)
	WHERE TextPointerID = @newTextPtID
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION JobSnapshotHistory
	COMMIT TRANSACTION JobSnapshotHistory
	exec master..nqp_sp_error @pidx
	RAISERROR('JobSnapshotHistory: failed to set @origPtr for jobid %d', 18, -1, @jobid)
	RETURN -1
END


DECLARE xmlPt_cursor CURSOR FOR
	SELECT XMLPt, isParameter FROM @textPtID order by id
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION JobSnapshotHistory
	COMMIT TRANSACTION JobSnapshotHistory
	exec master..nqp_sp_error @pidx
	RAISERROR('JobSnapshotHistory: failed to declare cursor xmlPt_cursor for jobid %d', 18, -1, @jobid)
	RETURN -1
END

OPEN xmlPt_cursor
IF (@@ERROR<>0)
BEGIN
	DEALLOCATE xmlPt_cursor
	ROLLBACK TRANSACTION JobSnapshotHistory
	COMMIT TRANSACTION JobSnapshotHistory
	exec master..nqp_sp_error @pidx
	RAISERROR('JobSnapshotHistory: failed to open cursor xmlPt_cursor for jobid %d', 18, -1, @jobid)
	RETURN -1
END

FETCH NEXT FROM xmlPt_cursor INTO @textPointerID, @isParameter
IF (@@ERROR<>0)
BEGIN
	DEALLOCATE xmlPt_cursor
	ROLLBACK TRANSACTION JobSnapshotHistory
	COMMIT TRANSACTION JobSnapshotHistory
	exec master..nqp_sp_error @pidx
	RAISERROR('JobSnapshotHistory: failed to fetch first from cursor xmlPt_cursor for jobid %d', 18, -1, @jobid)
	RETURN -1
END
WHILE (@@FETCH_STATUS = 0)
BEGIN	
	IF (@isParameter = 1)
	BEGIN
		SELECT @textptr = TEXTPTR(TextField), @appendLen = DATALENGTH(TextField)
			FROM dbo.TextPt (NOLOCK)
			WHERE TextPointerID = @textPointerID
		IF (@@ERROR<>0)
		BEGIN
			DEALLOCATE xmlPt_cursor
			ROLLBACK TRANSACTION JobSnapshotHistory
			COMMIT TRANSACTION JobSnapshotHistory
			exec master..nqp_sp_error @pidx
			RAISERROR('JobSnapshotHistory: failed to set @textptr from cursor xmlPt_cursor for jobid %d', 18, -1, @jobid)
			RETURN -1
		END
	
		UPDATETEXT TextPt.TextField @origPtr @datalength 0 TextPt.TextField @textptr
		IF (@@ERROR<>0)
		BEGIN
			DEALLOCATE xmlPt_cursor
			ROLLBACK TRANSACTION JobSnapshotHistory
			COMMIT TRANSACTION JobSnapshotHistory
			exec master..nqp_sp_error @pidx
			RAISERROR('JobSnapshotHistory: failed to updatetext from cursor xmlPt_cursor for jobid %d', 18, -1, @jobid)
			RETURN -1
		END
	END
	ELSE
	BEGIN
		SELECT @xmlText = TextField, @appendLen = DATALENGTH(TextField)
			FROM dbo.TextPt (NOLOCK)
			WHERE TextPointerID = @textPointerID
		IF (@@ERROR<>0)
		BEGIN
			DEALLOCATE xmlPt_cursor
			ROLLBACK TRANSACTION JobSnapshotHistory
			COMMIT TRANSACTION JobSnapshotHistory
			exec master..nqp_sp_error @pidx
			RAISERROR('JobSnapshotHistory: failed to select @xmlText from cursor xmlPt_cursor for jobid %d', 18, -1, @jobid)
			RETURN -1
		END

		SET @xmlText = REPLACE (@xmlText, CHAR(0), CHAR(32))

		UPDATETEXT TextPt.TextField @origPtr @datalength 0 @xmlText
		IF (@@ERROR<>0)
		BEGIN
			DEALLOCATE xmlPt_cursor
			ROLLBACK TRANSACTION JobSnapshotHistory
			COMMIT TRANSACTION JobSnapshotHistory
			exec master..nqp_sp_error @pidx
			RAISERROR('JobSnapshotHistory: failed to updatetext from cursor xmlPt_cursor for jobid %d', 18, -1, @jobid)
			RETURN -1
		END

	END

	SET @datalength = @datalength + @appendLen

	FETCH NEXT FROM xmlPt_cursor INTO @textPointerID, @isParameter
	IF (@@ERROR<>0)
	BEGIN
		DEALLOCATE xmlPt_cursor
		ROLLBACK TRANSACTION JobSnapshotHistory
		COMMIT TRANSACTION JobSnapshotHistory
		exec master..nqp_sp_error @pidx
		RAISERROR('JobSnapshotHistory: failed to fetch next from cursor xmlPt_cursor for jobid %d', 18, -1, @jobid)
		RETURN -1
	END
END
DEALLOCATE xmlPt_cursor


IF EXISTS (SELECT 1 FROM @actionTextPtID)
BEGIN
	SET @actionTag = '<ActionList>'
	SET @appendLen = DATALENGTH(@actionTag)
	UPDATETEXT TextPt.TextField @origPtr @datalength 0 @actionTag
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION JobSnapshotHistory
		COMMIT TRANSACTION JobSnapshotHistory
		exec master..nqp_sp_error @pidx
		RAISERROR('JobSnapshotHistory: failed to update text for @actionTag for jobid %d', 18, -1, @jobid)
		RETURN -1
	END
	SET @datalength = @datalength + @appendLen
END
DECLARE actionXmlPt_cursor CURSOR FOR
	SELECT ActionIdx, ActionName, ParameterXMLPt FROM @actionTextPtID
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION JobSnapshotHistory
	COMMIT TRANSACTION JobSnapshotHistory
	exec master..nqp_sp_error @pidx
	RAISERROR('JobSnapshotHistory: failed to declare cursor actionXmlPt_cursor for jobid %d', 18, -1, @jobid)
	RETURN -1
END
OPEN actionXmlPt_cursor 
IF (@@ERROR<>0)
BEGIN
	DEALLOCATE actionXmlPt_cursor
	ROLLBACK TRANSACTION JobSnapshotHistory
	COMMIT TRANSACTION JobSnapshotHistory
	exec master..nqp_sp_error @pidx
	RAISERROR('JobSnapshotHistory: failed to open cursor actionXmlPt_cursor for jobid %d', 18, -1, @jobid)
	RETURN -1
END
FETCH NEXT FROM actionXmlPt_cursor INTO @actionIdx, @actionName, @actionParameterXMLPt
IF (@@ERROR<>0)
BEGIN
	DEALLOCATE actionXmlPt_cursor
	ROLLBACK TRANSACTION JobSnapshotHistory
	COMMIT TRANSACTION JobSnapshotHistory
	exec master..nqp_sp_error @pidx
	RAISERROR('JobSnapshotHistory: failed to fetch first from actionXmlPt_cursor for jobid %d', 18, -1, @jobid)
	RETURN -1
END
WHILE (@@FETCH_STATUS = 0)
BEGIN
	SET @actionTag = '<ActionItem Name="'+@actionName+'" Idx="'+CAST(@actionIdx as VARCHAR(10))+'">'
	SET @appendLen = DATALENGTH(@actionTag)
	UPDATETEXT TextPt.TextField @origPtr @datalength 0 @actionTag
	IF (@@ERROR<>0)
	BEGIN
		DEALLOCATE actionXmlPt_cursor
		ROLLBACK TRANSACTION JobSnapshotHistory
		COMMIT TRANSACTION JobSnapshotHistory
		exec master..nqp_sp_error @pidx
		RAISERROR('JobSnapshotHistory: failed to update text for @actionTag from actionXmlPt_cursor for jobid %d', 18, -1, @jobid)
		RETURN -1
	END
	SET @datalength = @datalength + @appendLen

	SELECT @textptr = TEXTPTR(TextField), @appendLen = DATALENGTH(TextField)
		FROM dbo.TextPt (NOLOCK)
		WHERE TextPointerID = @actionParameterXMLPt
	IF (@@ERROR<>0)
	BEGIN
		DEALLOCATE actionXmlPt_cursor
		ROLLBACK TRANSACTION JobSnapshotHistory
		COMMIT TRANSACTION JobSnapshotHistory
		exec master..nqp_sp_error @pidx
		RAISERROR('JobSnapshotHistory: failed to retrieve @textptr from actionXmlPt_cursor for jobid %d', 18, -1, @jobid)
		RETURN -1
	END

	UPDATETEXT TextPt.TextField @origPtr @datalength 0 TextPt.TextField @textptr
	IF (@@ERROR<>0)
	BEGIN
		DEALLOCATE actionXmlPt_cursor
		ROLLBACK TRANSACTION JobSnapshotHistory
		COMMIT TRANSACTION JobSnapshotHistory
		exec master..nqp_sp_error @pidx
		RAISERROR('JobSnapshotHistory: failed to update text with @textptr from actionXmlPt_cursor for jobid %d', 18, -1, @jobid)
		RETURN -1
	END

	SET @datalength = @datalength + @appendLen

	SET @actionTag = '</ActionItem>'
	SET @appendLen = DATALENGTH(@actionTag)
	UPDATETEXT TextPt.TextField @origPtr @datalength 0 @actionTag
	IF (@@ERROR<>0)
	BEGIN
		DEALLOCATE actionXmlPt_cursor
		ROLLBACK TRANSACTION JobSnapshotHistory
		COMMIT TRANSACTION JobSnapshotHistory
		exec master..nqp_sp_error @pidx
		RAISERROR('JobSnapshotHistory: failed to update text with end action tag from actionXmlPt_cursor for jobid %d', 18, -1, @jobid)
		RETURN -1
	END
	SET @datalength = @datalength + @appendLen

	FETCH NEXT FROM actionXmlPt_cursor INTO @actionIdx, @actionName, @actionParameterXMLPt
	IF (@@ERROR<>0)
	BEGIN
		DEALLOCATE actionXmlPt_cursor
		ROLLBACK TRANSACTION JobSnapshotHistory
		COMMIT TRANSACTION JobSnapshotHistory
		exec master..nqp_sp_error @pidx
		RAISERROR('JobSnapshotHistory: failed to fetch next from actionXmlPt_cursor for jobid %d', 18, -1, @jobid)
		RETURN -1
	END
END
DEALLOCATE actionXmlPt_cursor

IF EXISTS (SELECT 1 FROM @actionTextPtID)
BEGIN
	SET @actionTag = '</ActionList>'
	SET @appendLen = DATALENGTH(@actionTag)
	UPDATETEXT TextPt.TextField @origPtr @datalength 0 @actionTag
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION JobSnapshotHistory
		COMMIT TRANSACTION JobSnapshotHistory
		exec master..nqp_sp_error @pidx
		RAISERROR('JobSnapshotHistory: failed to end ActionList tag for jobid %d', 18, -1, @jobid)
		RETURN -1
	END
	SET @datalength = @datalength + @appendLen
END


UPDATETEXT TextPt.TextField @origPtr @datalength 0 '</JobSnapshot>'
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION JobSnapshotHistory
	COMMIT TRANSACTION JobSnapshotHistory
	exec master..nqp_sp_error @pidx
	RAISERROR('JobSnapshotHistory: failed to fetch end JobSnapshot tag for jobid %d', 18, -1, @jobid)
	RETURN -1
END

SET @message = 'TextPtID=[' + CAST(@newTextPtID as VARCHAR(12)) + '] ' + @message 

EXEC @rc = dbo.CreateJobHistory @jobid, @ksname, @status, @message, @versid, @buildid, @sourceid
IF ((@@ERROR<>0) OR (@rc <> 0))
BEGIN
	ROLLBACK TRANSACTION JobSnapshotHistory
	COMMIT TRANSACTION JobSnapshotHistory
	exec master..nqp_sp_error @pidx
	RAISERROR('JobSnapshotHistory: failed create job snapshot history for jobid %d', 18, -1, @jobid)
	RETURN -1
END

COMMIT TRANSACTION JobSnapshotHistory
exec master..nqp_sp_done @pidx
RETURN 0


GO


