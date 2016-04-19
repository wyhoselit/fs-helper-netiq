IF OBJECT_ID ( 'dbo.UpdateEventStatusDirect', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateEventStatusDirect]
GO


CREATE PROCEDURE [dbo].[UpdateEventStatusDirect]
	@eventid int,
	@status int,				
	@actualstatus int output,	        
	@accountName nvarchar(256) = ''
WITH ENCRYPTION
AS




DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'UpdateEventStatusDirect', @pidx output, @stime output

DECLARE @nq_debug int
DECLARE @rc       int
DECLARE @origstatus int

EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	RAISERROR('failed dbo.GetGlobalPref 9999; @rc %d.', 18, -1, @rc)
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
	RAISERROR('UpdateEventStatusDirect: dbo.GetGlobalPref 72 failed; eventid %d has status %d, not %d', 18, -1, @eventid,@actualstatus,@origstatus) 
	exec master..nqp_sp_error @pidx
	RETURN -1
END

BEGIN TRANSACTION UpdateEventStatusDirect
SAVE TRANSACTION UpdateEventStatusDirect


DECLARE @sid VARBINARY(85)
SET @sid = SUSER_SID(@accountName)

EXEC @rc = dbo.GetEventLock
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION UpdateEventStatusDirect
	COMMIT TRANSACTION UpdateEventStatusDirect
	exec master..nqp_sp_error @pidx
	RAISERROR('UpdateEventStatusDirect: GetEventLock',18,-1)
	RETURN -1
END





SELECT @parenteventid=ParentEventID, @objid=ObjID, @severity=Severity,
	@occurrence=Occurrence, @o_status=Status&0xFF, @actualstatus=Status,
	@machinename=MachineName
	FROM dbo.Event
	WHERE EventID = @eventid
IF (@@ERROR <> 0 OR @@ROWCOUNT <> 1 OR (@actualstatus&0x80000000 = 0x80000000 )) 
BEGIN 	
	ROLLBACK TRANSACTION UpdateEventStatusDirect
	COMMIT TRANSACTION UpdateEventStatusDirect
	RAISERROR('UpdateEventStatusDirect: invalid eventid %d', 18, -1, @eventid) 
	exec master..nqp_sp_error @pidx
	RETURN -1
END


IF (@o_status = 1) AND (@status = 0)   
BEGIN
	ROLLBACK TRANSACTION UpdateEventStatusDirect
	COMMIT TRANSACTION UpdateEventStatusDirect
	RAISERROR('UpdateEventStatusDirect(%d): invalid status or transition %d -> %d', 18, -1, @eventid, @o_status, @status)
	exec master..nqp_sp_error @pidx
	RETURN -1
END
IF (@o_status = 2) AND (@status = 1)   
BEGIN
	ROLLBACK TRANSACTION UpdateEventStatusDirect
	COMMIT TRANSACTION UpdateEventStatusDirect
	RAISERROR('UpdateEventStatusDirect(%d): invalid status or transition %d -> %d', 18, -1, @eventid, @o_status, @status)
	exec master..nqp_sp_error @pidx
	RETURN -1
END
IF (@o_status = 2) AND (@status = 0)   
BEGIN
	ROLLBACK TRANSACTION UpdateEventStatusDirect
	COMMIT TRANSACTION UpdateEventStatusDirect
	
	exec master..nqp_sp_error @pidx
	RETURN -1
END



SELECT @oldstatus = @o_status, @oldseverity = @severity

IF (@parenteventid IS NULL)  
BEGIN 
	ROLLBACK TRANSACTION UpdateEventStatusDirect
	COMMIT TRANSACTION UpdateEventStatusDirect
	RAISERROR('UpdateEventStatusDirect(%d): parenteventid is null, this stored procedure cannot handle it.', 18, -1, @eventid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END  

ELSE  

BEGIN  
	UPDATE dbo.EventDetail
		SET AckUserID=@sid, AckTime = @now
		FROM dbo.Event E,dbo.EventDetail D
		WHERE E.EventID = @eventid AND E.Status&0xFF < @status AND D.EventID=@eventid
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION UpdateEventStatusDirect
		COMMIT TRANSACTION UpdateEventStatusDirect
		exec master..nqp_sp_error @pidx
		RAISERROR('UpdateEventStatusDirect: failed to update EventDetail, event %d',18, -1,@eventid)
		RETURN -1
	END

	UPDATE dbo.Event 
		SET Status = (Status&0xFFFFFF00|@status) , 
		ModificationTime = @mt
		WHERE EventID = @eventid AND Status&0xFF < @status
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION UpdateEventStatusDirect
		COMMIT TRANSACTION UpdateEventStatusDirect
		exec master..nqp_sp_error @pidx
		RAISERROR('UpdateEventStatusDirect: failed to update Event, event %d',18, -1,@eventid)
		RETURN -1
	END
	
	IF (@evt_aud = 1) 
	BEGIN
		SELECT @operation = CASE @status WHEN 0 THEN 'EVENT_OPEN' WHEN 1 THEN 'EVENT_ACKED' ELSE 'EVENT_CLOSED' END
		EXEC @rc = dbo.CreateEventHistory @eventid, @operation, @status, @machinename
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			ROLLBACK TRANSACTION UpdateEventStatusDirect
			COMMIT TRANSACTION UpdateEventStatusDirect
			EXEC master..nqp_sp_error @pidx
			RAISERROR('UpdateEventStatusDirect: CreateEventHistory failed, eventid %d',18,-1,@eventid)
			RETURN -1
		END
	END

	
	DECLARE @c1 int, @c2 int, @c3 int

	 
	SELECT @c1=COUNT(*),@c3=MIN(Status&0xFF) FROM dbo.Event WHERE ParentEventID=@parenteventid AND Status&0x80000000  = 0
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION UpdateEventStatusDirect
		COMMIT TRANSACTION UpdateEventStatusDirect
		exec master..nqp_sp_error @pidx
		RAISERROR('UpdateEventStatusDirect: failed to SELECT @c1=COUNT(*),@c3=MIN(Status&0xFF) FROM dbo.Event, parent eventid %d', 18, -1, @parenteventid)
		RETURN -1 
	END
	
	SELECT @c2=COUNT(*) FROM dbo.Event WHERE ParentEventID=@parenteventid AND Status&0xFF > 0 AND Status&0x80000000 = 0
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION UpdateEventStatusDirect
		COMMIT TRANSACTION UpdateEventStatusDirect
		exec master..nqp_sp_error @pidx
		RAISERROR('UpdateEventStatusDirect: failed to SELECT @c2=COUNT(*) FROM dbo.Event, parent eventid %d', 18, -1, @parenteventid)
		RETURN -1 
	END
	
	IF (@c1=@c2)
	BEGIN
		UPDATE dbo.EventDetail
			SET AckUserID=@sid, AckTime = @now 
			WHERE EventID=@parenteventid
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION UpdateEventStatusDirect
			COMMIT TRANSACTION UpdateEventStatusDirect
			exec master..nqp_sp_error @pidx
			RAISERROR('UpdateEventStatusDirect: failed to update parent eventdetail %d of eventid %d',18, -1, @parenteventid, @eventid)
			RETURN -1
		END
		
		UPDATE dbo.Event
			SET Status=(Status&0xFFFFFF00|@c3),  ModificationTime = @mt 
			WHERE EventID=@parenteventid
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION UpdateEventStatusDirect
			COMMIT TRANSACTION UpdateEventStatusDirect
			exec master..nqp_sp_error @pidx
			RAISERROR('UpdateEventStatusDirect: failed to update parent event %d of eventid %d',18, -1, @parenteventid, @eventid)
			RETURN -1
		END
	END

	IF (@o_status=0 )
	BEGIN
		
		
		SELECT @amt = -1 * @occurrence
		EXEC @rc = dbo.UpdateEventCountEx @objid, @severity, @amt
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			ROLLBACK TRANSACTION UpdateEventStatusDirect
			COMMIT TRANSACTION UpdateEventStatusDirect
			exec master..nqp_sp_error @pidx
			RAISERROR('UpdateEventStatusDirect: dbo.UpdateEventCountEx failed; eventid %d',18, -1, @eventid)
			RETURN -1
		END
	END
END 


IF (@status=2)
BEGIN
	EXEC @mt = dbo.MoveArchiveEvent @eventid, 9, 0 	
	IF (@@ERROR<>0 OR @mt<>0 OR @mt IS NULL)
	BEGIN
		ROLLBACK TRANSACTION UpdateEventStatusDirect
		COMMIT TRANSACTION UpdateEventStatusDirect
		RAISERROR('UpdateEventStatusDirect: MoveArchiveEvent failed, eventid %d',18,-1,@eventid)
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
END

IF (@nq_debug = 1)
BEGIN
	EXEC dbo.verifyEvent @eventid, 'before commit in UpdateEventStatusDirect'
	IF (@@trancount = 0) 
	BEGIN
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
END

COMMIT TRANSACTION UpdateEventStatusDirect

SELECT  @actualstatus=Status
	FROM dbo.Event
	WHERE EventID = @eventid
exec master..nqp_sp_done @pidx, @stime 
RETURN 0



GO


