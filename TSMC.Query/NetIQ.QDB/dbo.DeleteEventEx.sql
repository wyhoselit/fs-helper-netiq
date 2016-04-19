IF OBJECT_ID ( 'dbo.DeleteEventEx', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteEventEx]
GO


CREATE PROCEDURE [dbo].[DeleteEventEx]
	@eventid int,
	@batch int = 1
WITH ENCRYPTION
AS
DECLARE @mt int, @now int, @parenteventid int, @status int, @o_status int, @occr int, 
	@sev int, @rootsrvobjid int, @commentexist int, @machinename varchar(128)
DECLARE @pidx int, @stime int, @rc int, @evt_aud int
EXEC master..nq_time @mt output
EXEC master..nq_now @now output

exec master..nqp_sp_try 'DeleteEventEx', @pidx output, @stime output

DECLARE @nq_debug int
EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('DeleteEventEx: failed dbo.GetGlobalPref 9999; eventid %d.', 18, -1, @eventid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

EXEC @rc = dbo.GetGlobalPref 72 , @evt_aud output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('DeleteEventEx: failed dbo.GetGlobalPref 72; eventid %d.', 18, -1, @eventid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

BEGIN TRANSACTION DeleteEventEx
SAVE TRANSACTION DeleteEventEx




EXEC @rc = dbo.GetEventLock
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION DeleteEventEx
	COMMIT TRANSACTION DeleteEventEx
	exec master..nqp_sp_error @pidx
	RAISERROR('DeleteEventEx: GetEventLock',18,-1)
	RETURN -1
END

SELECT @parenteventid=ParentEventID, @commentexist=(Status&0x40000000), @machinename=MachineName, @status=(Status&0xFF), 
	@o_status=Status, @occr = -1*Occurrence, @sev=Severity, @rootsrvobjid=RootSrvObjID
	FROM dbo.Event
	WHERE EventID = @eventid
IF (@@ERROR<>0 OR @@ROWCOUNT<>1 OR (@o_status&0x80000000 = 0x80000000 ))
BEGIN 
	ROLLBACK TRANSACTION DeleteEventEx
	COMMIT TRANSACTION DeleteEventEx
	IF (@batch=0 OR @nq_debug = 1)
		RAISERROR('DeleteEventEx: invalid eventid %d.', 18, -1, @eventid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END
IF (@status <> 2)
BEGIN
	ROLLBACK TRANSACTION DeleteEventEx
	COMMIT TRANSACTION DeleteEventEx
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('DeleteEventEx: failed to delete event %d. only a closed event can be deleted.', 18, -1, @eventid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

IF (@parenteventid IS NULL) 
BEGIN

	DELETE dbo.EventDetailAction
		FROM dbo.Event E
		WHERE (E.ParentEventID=@eventid OR E.EventID=@eventid) AND E.EventID=dbo.EventDetailAction.EventID
	IF (@@ERROR <> 0)
	BEGIN 
		ROLLBACK TRANSACTION DeleteEventEx
		COMMIT TRANSACTION DeleteEventEx
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('DeleteEventEx: failed to delete eventdetailaction with eventid %d', 18, -1, @eventid) 
		exec master..nqp_sp_error @pidx
		RETURN -1
	END

	DELETE dbo.EventDetail 
		FROM dbo.Event E
		WHERE (E.ParentEventID=@eventid OR E.EventID=@eventid) AND E.EventID=dbo.EventDetail.EventID
	IF (@@ERROR <> 0)
	BEGIN 
		ROLLBACK TRANSACTION DeleteEventEx
		COMMIT TRANSACTION DeleteEventEx
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('DeleteEventEx: failed to delete eventdetail with eventid %d', 18, -1, @eventid) 
		exec master..nqp_sp_error @pidx
		RETURN -1
	END

	CREATE TABLE #childevt_tmp
		(
		RootSrvObjID int NOT NULL,
		EventID int,
		Severity int
		)

	INSERT INTO #childevt_tmp (RootSrvObjID, EventID, Severity)
		SELECT DISTINCT RootSrvObjID, EventID, Severity
		FROM dbo.Event (NOLOCK)
		WHERE ParentEventID = @eventid AND Status&0x80000000=0 
	IF (@@ERROR <> 0)
	BEGIN 
		ROLLBACK TRANSACTION DeleteEventEx
		COMMIT TRANSACTION DeleteEventEx
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('DeleteEventEx: failed to delete eventdetail with eventid %d', 18, -1, @eventid) 
		exec master..nqp_sp_error @pidx
		RETURN -1
	END

	
	IF (@evt_aud = 1) 
	BEGIN
		INSERT INTO dbo.EventHistory (EventID, UserID, LogTime, Operation, Status, ModificationTime, MachineName)
			SELECT EventID, SUSER_SID(), @now, 'EVENT_DELETE', 2, @mt, @machinename
			FROM #childevt_tmp
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION DeleteEventEx
			COMMIT TRANSACTION DeleteEventEx
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('DeleteEventEx: failed to insert EventHistory, eventid %d',18, -1,@eventid) 
			exec master..nqp_sp_error @pidx
			RETURN -1 
		END
	END

	 
	UPDATE dbo.Event
		SET ModificationTime = @mt, 
		Status=Status|0x80000000  
		WHERE ParentEventID=@eventid OR EventID=@eventid
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION DeleteEventEx
		COMMIT TRANSACTION DeleteEventEx
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('DeleteEventEx: failed to delete event with eventid %d', 18, -1, @eventid) 
		exec master..nqp_sp_error @pidx
		RETURN -1
	END

END
ELSE 
BEGIN
	
	DELETE dbo.EventDetailAction WHERE EventID=@eventid
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION DeleteEventEx
		COMMIT TRANSACTION DeleteEventEx
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('DeleteEventEx: failed to delete eventdetailaction %d', 18, -1, @eventid)
		exec master..nqp_sp_error @pidx
		RETURN -1
	END

	DELETE dbo.EventDetail WHERE EventID=@eventid
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION DeleteEventEx
		COMMIT TRANSACTION DeleteEventEx
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('DeleteEventEx: failed to delete eventdetail %d', 18, -1, @eventid)
		exec master..nqp_sp_error @pidx
		RETURN -1
	END

	
	UPDATE dbo.Event
		SET ModificationTime = @mt,
		Status=Status|0x80000000 
		WHERE EventID=@eventid
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION DeleteEventEx
		COMMIT TRANSACTION DeleteEventEx
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('DeleteEventEx: failed to delete event %d', 18, -1, @eventid)
		exec master..nqp_sp_error @pidx
		RETURN -1
	END 


	
	IF (@evt_aud = 1) 
	BEGIN
		EXEC @rc = dbo.CreateEventHistory @eventid, 'EVENT_DELETE', 2, @machinename
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			ROLLBACK TRANSACTION DeleteEventEx
			COMMIT TRANSACTION DeleteEventEx
			EXEC master..nqp_sp_error @pidx
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('DeleteEventEx: CreateEventHistory failed, eventid %d',18,-1,@eventid)
			RETURN -1
		END
	END

	
	DECLARE @cnt int
	UPDATE dbo.Event
		SET Occurrence = CASE WHEN Occurrence+@occr >= 0 THEN Occurrence+@occr ELSE 0 END,
			@cnt = CASE WHEN Occurrence+@occr >= 0 THEN Occurrence+@occr ELSE 0 END,
			@status = Status&0xFF,
			ModificationTime = @mt,
			ChildComment = CASE WHEN @commentexist<>0 THEN CASE WHEN ChildComment-1>=0 THEN ChildComment-1 ELSE 0 END ELSE ChildComment END
		WHERE EventID = @parenteventid
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION DeleteEventEx
		COMMIT TRANSACTION DeleteEventEx
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('DeleteEventEx: failed to update parent event of eventid %d', 18, -1, @eventid)
		exec master..nqp_sp_error @pidx
		RETURN -1
	END

	IF (@cnt=0 AND @status=2)  
	BEGIN
		
		DELETE dbo.EventDetailAction WHERE EventID=@parenteventid
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION DeleteEventEx
			COMMIT TRANSACTION DeleteEventEx
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('DeleteEventEx: failed to delete eventdetailaction %d', 18, -1, @eventid)
			exec master..nqp_sp_error @pidx
			RETURN -1 
		END

		DELETE dbo.EventDetail WHERE EventID=@parenteventid
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION DeleteEventEx
			COMMIT TRANSACTION DeleteEventEx
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('DeleteEventEx: failed to delete eventdetail %d', 18, -1, @eventid)
			exec master..nqp_sp_error @pidx
			RETURN -1 
		END

		 
		UPDATE dbo.Event
			SET ModificationTime = @mt, 
			Status=Status|0x80000000  
			WHERE EventID=@parenteventid
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION DeleteEventEx
			COMMIT TRANSACTION DeleteEventEx
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('DeleteEventEx: failed to delete parent event of eventid %d', 18, -1, @parenteventid, @eventid) 
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
	END
END

IF (@nq_debug = 1)
BEGIN
	EXEC dbo.verifyEvent @eventid, 'DeleteEventEx'
	IF (@@trancount = 0) 
	BEGIN
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
END

COMMIT TRANSACTION DeleteEventEx
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


