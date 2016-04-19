IF OBJECT_ID ( 'dbo.UpdateEventStatusEx', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateEventStatusEx]
GO


CREATE PROCEDURE [dbo].[UpdateEventStatusEx]
	@eventid int,
	@status int,				
	@origstatus int,		
	@actualstatus int output,	 
	@batch int = 1,
	@accountName nvarchar(256) = ''
WITH ENCRYPTION
AS




DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'UpdateEventStatusEx', @pidx output, @stime output

DECLARE @nq_debug int
DECLARE @rc       int
EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('failed dbo.GetGlobalPref 9999; @rc %d.', 18, -1, @rc)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

if (@origstatus = -1)
BEGIN
	SELECT @origstatus = Status FROM dbo.Event WHERE EventID = @eventid
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('UpdateEventStatusEx(%d): failed to retrieve the original status for event (ID = %d)', 18, -1, @eventid)
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
	SET @origstatus = @origstatus & 0xBFFFFFFF
END

IF (@status<=@origstatus)
BEGIN
	RETURN 0
END

IF (@status <> 1  AND @status <> 2 )
BEGIN
	
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('UpdateEventStatusEx(%d): invalid status or transition %d -> %d', 18, -1, @eventid, @origstatus, @status)
	exec master..nqp_sp_error @pidx
	RETURN -1
END



DECLARE @mt int, @now int, @amt int, @parenteventid int, @objid int, @severity int, 
	@occurrence int, @o_status int, @time int

DECLARE @oldstatus int, @oldseverity int, @evt_aud int, @operation varchar(40),
	@machinename varchar(128)		

EXEC master..nq_time @mt output
EXEC master..nq_now @now output


EXEC @rc = dbo.GetGlobalPref 72 , @evt_aud output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('UpdateEventStatusEx: dbo.GetGlobalPref 72 failed; eventid %d has status %d, not %d', 18, -1, @eventid,@actualstatus,@origstatus) 
	exec master..nqp_sp_error @pidx
	RETURN -1
END

BEGIN TRANSACTION UpdateEventStatusEx
SAVE TRANSACTION UpdateEventStatusEx

DECLARE @sid VARBINARY(85)
SET @sid = SUSER_SID(@accountName)

EXEC @rc = dbo.GetEventLock
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION UpdateEventStatusEx
	COMMIT TRANSACTION UpdateEventStatusEx
	exec master..nqp_sp_error @pidx
	RAISERROR('UpdateEventStatusEx: GetEventLock',18,-1)
	RETURN -1
END





SELECT @parenteventid=ParentEventID, @objid=ObjID, @severity=Severity,
	@occurrence=Occurrence, @o_status=Status&0xFF, @actualstatus=Status,
	@machinename=MachineName
	FROM dbo.Event
	WHERE EventID = @eventid

IF (@@ERROR <> 0 OR @@ROWCOUNT <> 1 OR (@actualstatus&0x80000000 = 0x80000000 )) 
BEGIN 	
	ROLLBACK TRANSACTION UpdateEventStatusEx
	COMMIT TRANSACTION UpdateEventStatusEx
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('UpdateEventStatusEx: invalid eventid %d', 18, -1, @eventid) 
	exec master..nqp_sp_error @pidx
	RETURN -1
END



IF (@origstatus <> @actualstatus&0xFF)
BEGIN 	
	ROLLBACK TRANSACTION UpdateEventStatusEx
	COMMIT TRANSACTION UpdateEventStatusEx
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('UpdateEventStatusEx: eventid %d has status %d, not %d', 18, -1, @eventid,@actualstatus,@origstatus) 
	exec master..nqp_sp_error @pidx
	RETURN -1
END


SELECT @oldstatus = @o_status, @oldseverity = @severity


IF (@parenteventid IS NULL)
BEGIN 
	IF (@o_status=0 )
	BEGIN 
		DECLARE @e_objid int, @e_sev int, @e_occ int
		CREATE TABLE #EventSeveritySummary
			(
			ObjID int NOT NULL,
			Severity int, 
			OccurenceCount int NULL
			)
		
		
		INSERT #EventSeveritySummary (ObjID, Severity, OccurenceCount)
			SELECT ObjID,Severity,SUM(Occurrence)
			FROM dbo.Event WITH (index=Event_ParentEventID_idx)
			WHERE ParentEventID=@eventid AND Status&0xFF=0
			GROUP BY ObjID,Severity
		IF (@@ERROR<>0)
		BEGIN
			ROLLBACK TRANSACTION UpdateEventStatusEx
			COMMIT TRANSACTION UpdateEventStatusEx
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('UpdateEventStatusEx: INSERT #EventSeveritySummary failed; eventid %d has status %d, not %d', 18, -1, @eventid,@actualstatus,@origstatus) 
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
		IF (SELECT COUNT(*) FROM #EventSeveritySummary)=1 
		BEGIN
			SELECT @e_objid=ObjID,@e_sev=Severity,@e_occ = -1*OccurenceCount FROM #EventSeveritySummary
			EXEC @rc = dbo.UpdateEventCountEx @e_objid,@e_sev,@e_occ
			IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
			BEGIN
				ROLLBACK TRANSACTION UpdateEventStatusEx
				COMMIT TRANSACTION UpdateEventStatusEx
				IF (@batch=0 OR @nq_debug=1)
					RAISERROR('UpdateEventStatusEx: dbo.UpdateEventCountEx failed; eventid %d has status %d, not %d', 18, -1, @eventid,@actualstatus,@origstatus) 
				exec master..nqp_sp_error @pidx
				RETURN -1
			END
		END
		ELSE
		BEGIN
			DECLARE curs_child CURSOR FOR SELECT ObjID, Severity, -1*OccurenceCount FROM #EventSeveritySummary WHERE ObjID IS NOT NULL
			OPEN curs_child
			FETCH NEXT FROM curs_child INTO @e_objid, @e_sev, @e_occ
			WHILE (@@FETCH_STATUS = 0)
			BEGIN
				EXEC @rc = dbo.UpdateEventCountEx @e_objid, @e_sev, @e_occ
				IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
				BEGIN
					DEALLOCATE curs_child
					ROLLBACK TRANSACTION UpdateEventStatusEx
					COMMIT TRANSACTION UpdateEventStatusEx
					IF (@batch=0 OR @nq_debug=1)
						RAISERROR('UpdateEventStatusEx: dbo.UpdateEventCountEx failed; eventid %d has status %d, not %d', 18, -1, @eventid,@actualstatus,@origstatus) 
					exec master..nqp_sp_error @pidx
					RETURN -1
				END
				FETCH NEXT FROM curs_child INTO @e_objid, @e_sev, @e_occ
			END
			DEALLOCATE curs_child
		END
		DROP TABLE #EventSeveritySummary
	END  

		
	UPDATE dbo.EventDetail
		SET AckUserID = @sid, AckTime = @now
		FROM dbo.Event E
		WHERE E.ParentEventID=@eventid AND Status&0xFF < @status AND E.EventID=dbo.EventDetail.EventID
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION UpdateEventStatusEx
		COMMIT TRANSACTION UpdateEventStatusEx
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('UpdateEventStatusEx: failed to update child events of eventdetail %d',18, -1,@eventid)
		exec master..nqp_sp_error @pidx
		RETURN -1 
	END

	
	IF (@evt_aud = 1) 
	BEGIN
		SELECT @operation = CASE @status WHEN 0 THEN 'EVENT_OPEN' WHEN 1 THEN 'EVENT_ACKED' ELSE 'EVENT_CLOSED' END
		INSERT INTO dbo.EventHistory (EventID, UserID, LogTime, Operation, Status, ModificationTime, MachineName)
			SELECT EventID, @sid, @now, @operation, @status, @mt, @machinename
			FROM dbo.Event WHERE ParentEventID = @eventid AND Status&0x80000000=0 AND Status&0xFF < @status
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION UpdateEventStatusEx
			COMMIT TRANSACTION UpdateEventStatusEx
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('UpdateEventStatusEx: failed to insert EventHistory, eventid %d',18, -1,@eventid) 
			exec master..nqp_sp_error @pidx
			RETURN -1 
		END
	END
	
	
	UPDATE dbo.Event
		SET Status = (Status&0xFFFFFF00|@status), 
		ModificationTime = @mt
		WHERE ParentEventID = @eventid AND Status&0xFF < @status
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION UpdateEventStatusEx
		COMMIT TRANSACTION UpdateEventStatusEx
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('UpdateEventStatusEx: failed to update child events of eventid %d',18, -1,@eventid) 
		exec master..nqp_sp_error @pidx
		RETURN -1 
	END

	
	UPDATE dbo.EventDetail
		SET AckUserID = @sid, AckTime = @now
		FROM dbo.Event E,dbo.EventDetail D
		WHERE E.EventID = @eventid AND E.Status&0xFF < @status AND D.EventID=@eventid
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION UpdateEventStatusEx
		COMMIT TRANSACTION UpdateEventStatusEx
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('UpdateEventStatusEx: failed to update eventdetail %d',18, -1,@eventid)
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
	UPDATE dbo.Event
		SET Status = (Status&0xFFFFFF00|@status) , 
		ModificationTime = @mt
		WHERE EventID = @eventid AND Status&0xFF < @status
	IF (@@ERROR <> 0)	
	BEGIN

		ROLLBACK TRANSACTION UpdateEventStatusEx
		COMMIT TRANSACTION UpdateEventStatusEx
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('UpdateEventStatusEx: failed to update event %d',18, -1,@eventid)
		exec master..nqp_sp_error @pidx
		RETURN -1
	END

	

END  

ELSE  

BEGIN  
	UPDATE dbo.EventDetail
		SET AckUserID=@sid, AckTime = @now
		FROM dbo.Event E,dbo.EventDetail D
		WHERE E.EventID = @eventid AND E.Status&0xFF < @status AND D.EventID=@eventid
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION UpdateEventStatusEx
		COMMIT TRANSACTION UpdateEventStatusEx
		exec master..nqp_sp_error @pidx
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('UpdateEventStatusEx: failed to update EventDetail, event %d',18, -1,@eventid)
		RETURN -1
	END

	UPDATE dbo.Event 
		SET Status = (Status&0xFFFFFF00|@status) , 
		ModificationTime = @mt
		WHERE EventID = @eventid AND Status&0xFF < @status
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION UpdateEventStatusEx
		COMMIT TRANSACTION UpdateEventStatusEx
		exec master..nqp_sp_error @pidx
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('UpdateEventStatusEx: failed to update Event, event %d',18, -1,@eventid)
		RETURN -1
	END
	
	IF (@evt_aud = 1) 
	BEGIN
		SELECT @operation = CASE @status WHEN 0 THEN 'EVENT_OPEN' WHEN 1 THEN 'EVENT_ACKED' ELSE 'EVENT_CLOSED' END
		EXEC @rc = dbo.CreateEventHistory @eventid, @operation, @status, @machinename, @accountName
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			ROLLBACK TRANSACTION UpdateEventStatusEx
			COMMIT TRANSACTION UpdateEventStatusEx
			EXEC master..nqp_sp_error @pidx
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('UpdateEventStatusEx: CreateEventHistory failed, eventid %d',18,-1,@eventid)
			RETURN -1
		END
	END

	
	DECLARE @c1 int, @c2 int, @c3 int

	 
	SELECT @c1=COUNT(*),@c3=MIN(Status&0xFF) FROM dbo.Event WHERE ParentEventID=@parenteventid AND Status&0x80000000  = 0
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION UpdateEventStatusEx
		COMMIT TRANSACTION UpdateEventStatusEx
		exec master..nqp_sp_error @pidx
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('UpdateEventStatusEx: failed to SELECT @c1=COUNT(*),@c3=MIN(Status&0xFF) FROM dbo.Event, parent eventid %d', 18, -1, @parenteventid)
		RETURN -1 
	END
	
	SELECT @c2=COUNT(*) FROM dbo.Event WHERE ParentEventID=@parenteventid AND Status&0xFF > 0 AND Status&0x80000000 = 0
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION UpdateEventStatusEx
		COMMIT TRANSACTION UpdateEventStatusEx
		exec master..nqp_sp_error @pidx
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('UpdateEventStatusEx: failed to SELECT @c2=COUNT(*) FROM dbo.Event, parent eventid %d', 18, -1, @parenteventid)
		RETURN -1 
	END
	
	IF (@c1=@c2)
	BEGIN
		UPDATE dbo.EventDetail
			SET AckUserID=@sid, AckTime = @now 
			WHERE EventID=@parenteventid
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION UpdateEventStatusEx
			COMMIT TRANSACTION UpdateEventStatusEx
			exec master..nqp_sp_error @pidx
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('UpdateEventStatusEx: failed to update parent eventdetail %d of eventid %d',18, -1, @parenteventid, @eventid)
			RETURN -1
		END
		
		UPDATE dbo.Event
			SET Status=(Status&0xFFFFFF00|@c3),  ModificationTime = @mt 
			WHERE EventID=@parenteventid
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION UpdateEventStatusEx
			COMMIT TRANSACTION UpdateEventStatusEx
			exec master..nqp_sp_error @pidx
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('UpdateEventStatusEx: failed to update parent event %d of eventid %d',18, -1, @parenteventid, @eventid)
			RETURN -1
		END
	END

	IF (@o_status=0 )
	BEGIN
		
		
		SELECT @amt = -1 * @occurrence
		EXEC @rc = dbo.UpdateEventCountEx @objid, @severity, @amt
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			ROLLBACK TRANSACTION UpdateEventStatusEx
			COMMIT TRANSACTION UpdateEventStatusEx
			exec master..nqp_sp_error @pidx
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('UpdateEventStatusEx: dbo.UpdateEventCountEx failed; eventid %d',18, -1, @eventid)
			RETURN -1
		END
	END
END 


IF (@status=2)
BEGIN
	EXEC @mt = dbo.MoveArchiveEvent @eventid, 9, @batch	
	IF (@@ERROR<>0 OR @mt<>0 OR @mt IS NULL)
	BEGIN
		ROLLBACK TRANSACTION UpdateEventStatusEx
		COMMIT TRANSACTION UpdateEventStatusEx
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('UpdateEventStatusEx: MoveArchiveEvent failed, eventid %d',18,-1,@eventid)
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
END




BEGIN

	DECLARE	@parent			INT
	SET		@parent			= NULL

	DECLARE	@maxseverity	INT
	SET		@maxseverity	= NULL
	
	DECLARE	@msg			VARCHAR(255)
	SET		@msg			= NULL

	

	SELECT	@parent = ParentEventID
	FROM	dbo.Event
	WHERE	EventID = @eventid
	
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION UpdateEventStatusEx
		COMMIT TRANSACTION UpdateEventStatusEx
		exec master..nqp_sp_error @pidx
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('UpdateEventStatusEx: dbo.UpdateEventCountEx failed; eventid %d',18, -1, @eventid)
		RETURN -1
	END	

	IF (@parent is not null)
	BEGIN

		

		SELECT	TOP 1
				@maxseverity = Severity, @msg = EventMsg
		FROM	dbo.Event
		WHERE	(ParentEventID = @parent) AND ((Status & 0xFF) = 0)
		ORDER	BY Severity Asc		

		IF (@@ERROR<>0)
		BEGIN
			ROLLBACK TRANSACTION UpdateEventStatusEx
			COMMIT TRANSACTION UpdateEventStatusEx
			exec master..nqp_sp_error @pidx
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('UpdateEventStatusEx: dbo.UpdateEventCountEx failed; eventid %d',18, -1, @eventid)
			RETURN -1
		END	

		IF (@maxseverity is not null)
		BEGIN
			EXEC master..nq_time @mt output
			
			UPDATE	dbo.Event
			SET		Severity			= @maxseverity,
					EventMsg			= @msg,
					ModificationTime	= @mt		
			WHERE	EventID = @parent
			
			IF (@@ERROR<>0)
			BEGIN
				ROLLBACK TRANSACTION UpdateEventStatusEx
				COMMIT TRANSACTION UpdateEventStatusEx
				exec master..nqp_sp_error @pidx
				IF (@batch=0 OR @nq_debug=1)
					RAISERROR('UpdateEventStatusEx: dbo.UpdateEventCountEx failed; eventid %d',18, -1, @eventid)
				RETURN -1
			END
		END
	END
END


IF (@nq_debug = 1)
BEGIN
	EXEC dbo.verifyEvent @eventid, 'before commit in UpdateEventStatusEx'
	IF (@@trancount = 0) 
	BEGIN
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
END

COMMIT TRANSACTION UpdateEventStatusEx
exec master..nqp_sp_done @pidx, @stime 
RETURN 0



GO


