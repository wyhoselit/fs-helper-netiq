IF OBJECT_ID ( 'dbo.IncrementEventCount', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[IncrementEventCount]
GO


CREATE PROCEDURE [dbo].[IncrementEventCount]
	@childeventid int,
	@increment int,
	@lastoccurtime int,
	@realchildeventid int out,
	@agtmsg text	
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'IncrementEventCount', @pidx output, @stime output






DECLARE @status int, @parenteventid int, @severity int, @objid int, 
	@occurrence int, @mt int, @rc int, @eventmsg varchar(255), @ec_cfg int,
	@machinename varchar(128), @statflg int

DECLARE @jobid int, @actionmsg varchar(255), @aidx_cnt int, @agtmsg_len int
DECLARE @oldstatus int, @oldseverity int, @progautoacksev int, @now int
DECLARE @actualstatus int, @evt_aud int



SELECT @realchildeventid=@childeventid, @agtmsg_len = ISNULL(DATALENGTH(@agtmsg),0)

EXEC @rc = dbo.GetGlobalPref 66, @ec_cfg output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('IncrementEventCount: GetGlobalPref 66',18,-1)
	RETURN -1
END
EXEC @rc = dbo.GetGlobalPref 71, @progautoacksev output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('IncrementEventCount: GetGlobalPref 71',18,-1)
	RETURN -1
END
EXEC @rc = dbo.GetGlobalPref 72 , @evt_aud output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('IncrementEventCount: GetGlobalPref 72',18,-1)
	RETURN -1
END

DECLARE @nq_debug int
EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	RAISERROR('failed dbo.GetGlobalPref 9999.', 18, -1)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

EXEC master..nq_time @mt output

BEGIN TRANSACTION IncrementEventCount
SAVE TRANSACTION IncrementEventCount

EXEC @rc = dbo.GetEventLock
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION IncrementEventCount
	COMMIT TRANSACTION IncrementEventCount
	exec master..nqp_sp_error @pidx
	RAISERROR('IncrementEventCount: GetEventLock',18,-1)
	RETURN -1
END




SELECT @parenteventid=ParentEventID, @status=Status, @severity=Severity, 
	@objid=ObjID, @occurrence=Occurrence, @eventmsg=EventMsg, @jobid=JobID,
	@machinename=MachineName
	FROM dbo.Event WITH (index=1)
	WHERE EventID=@childeventid AND Status&0x80000000=0
IF (@@ROWCOUNT<>1 OR @@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION IncrementEventCount
	COMMIT TRANSACTION IncrementEventCount
	exec master..nqp_sp_error @pidx
	RAISERROR('IncrementEventCount: invalid child eventid %d', 18, -1, @childeventid)
	RETURN -1025
END


SELECT @oldstatus = @status, @oldseverity = @severity, @statflg = 0

IF (@parenteventid IS NULL)
BEGIN
	ROLLBACK TRANSACTION IncrementEventCount
	COMMIT TRANSACTION IncrementEventCount
	exec master..nqp_sp_error @pidx
	RAISERROR('IncrementEventCount: event %d is a parent event',18,-1,@childeventid)
	RETURN -1
END


IF (@status&0xFF = 2 AND @progautoacksev>0 AND @severity>@progautoacksev) 
BEGIN
	UPDATE dbo.Event
		SET	Occurrence=Occurrence+@increment,
		LastOccurTime = CASE WHEN LastOccurTime>@lastoccurtime THEN LastOccurTime ELSE @lastoccurtime END,
		Status = @status,
		ObjID = @objid,
		ModificationTime=@mt
		WHERE EventID=@childeventid

	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION IncrementEventCount
		COMMIT TRANSACTION IncrementEventCount
		exec master..nqp_sp_error @pidx
		RAISERROR('IncrementEventCount: failed to update autoclose eventcount of child eventid %d',18,-1,@childeventid)
		RETURN -1
	END

END
ELSE IF (@status&0xFF <= 1 AND @ec_cfg <> 1) OR (@status&0xFF = 0)
BEGIN
	IF (@ec_cfg = 0)
	BEGIN
		SELECT @status = @status & 0xFFFFFF00
		SELECT @statflg = 1
	END

	
	UPDATE dbo.Event
		SET	Occurrence=Occurrence+@increment,
		LastOccurTime = CASE WHEN LastOccurTime>@lastoccurtime THEN LastOccurTime ELSE @lastoccurtime END,
		Status = @status,
		ObjID = @objid,
		ModificationTime=@mt
		WHERE EventID=@childeventid

	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION IncrementEventCount
		COMMIT TRANSACTION IncrementEventCount
		exec master..nqp_sp_error @pidx
		RAISERROR('IncrementEventCount: failed to update eventcount of child eventid %d',18,-1,@childeventid)
		RETURN -1
	END




	IF (@evt_aud = 1 and @status&0x0FF=1)	 
	BEGIN
		EXEC @rc = dbo.CreateEventHistory @childeventid, 'EVENT_RE-OPEN', @status, @machinename
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			ROLLBACK TRANSACTION IncrementEventCount
			COMMIT TRANSACTION IncrementEventCount
			EXEC master..nqp_sp_error @pidx
			RAISERROR('IncrementEventCount: CreateEventHistory failed, eventid %d',18,-1,@childeventid)
			RETURN -1
		END
	END

END
ELSE
BEGIN
	 
	INSERT dbo.Event(ParentEventID,JobID,MachineObjID,MachineName,Status,LastOccurTime,
		ObjID,KPName,Severity,EventMsg,Occurrence,IconID,ModificationTime,ChildComment,RootSrvObjID)
		SELECT ParentEventID,JobID,MachineObjID,MachineName,0,CASE WHEN LastOccurTime<@lastoccurtime THEN @lastoccurtime 
		ELSE LastOccurTime END,ObjID,KPName,Severity,EventMsg,@increment,IconID,@mt,0,RootSrvObjID
		FROM dbo.Event
		WHERE EventID=@childeventid

	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION IncrementEventCount
		COMMIT TRANSACTION IncrementEventCount
		exec master..nqp_sp_error @pidx
		RAISERROR('IncrementEventCount: failed to dup a new child Event from eventid %d',18,-1,@childeventid)
		RETURN -1
	END

	SELECT @realchildeventid = @@IDENTITY
	SELECT @status = @status&0xFFFFFF00  
	SELECT @statflg = 1



	IF (@evt_aud = 1) 
	BEGIN
		EXEC @rc = dbo.CreateEventHistory @realchildeventid, 'EVENT_OPEN', @status, @machinename
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			ROLLBACK TRANSACTION IncrementEventCount
			COMMIT TRANSACTION IncrementEventCount
			EXEC master..nqp_sp_error @pidx
			RAISERROR('IncrementEventCount: CreateEventHistory failed, eventid %d',18,-1,@realchildeventid)
			RETURN -1
		END
	END

	INSERT dbo.EventDetail (EventID,DropKPObjID,FirstOccurTime,TypeObjName,UserStatusID, AJobID,ActionIdxString, AgentMsgshort, AgentMsglong)
		SELECT @realchildeventid,DropKPObjID,CASE WHEN FirstOccurTime<@lastoccurtime THEN FirstOccurTime ELSE @lastoccurtime END,TypeObjName,NULL, NULL,ActionIdxString, AgentMsgshort, AgentMsglong
		FROM dbo.EventDetail
		WHERE EventID=@childeventid

	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION IncrementEventCount 
		COMMIT TRANSACTION IncrementEventCount 
		exec master..nqp_sp_error @pidx
		RAISERROR('IncrementEventCount: failed to dup a new child EventDetail from eventid %d',18,-1,@childeventid)
		RETURN -1
	END

	
	INSERT dbo.EventDetailAction (EventID, ActionIdx, ActionMsg, AKPName, Status, ActionStartTime, ActionEndTime)
		SELECT @realchildeventid, ActionIdx, 'Undefined State', AKPName, (Status&0x100FF), ActionStartTime, ActionEndTime
		FROM dbo.EventDetailAction
		WHERE EventID=@childeventid
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION IncrementEventCount
		COMMIT TRANSACTION IncrementEventCount
		exec master..nqp_sp_error @pidx
		RAISERROR('IncrementEventCount: failed to create eventdetailaction, eventid %d, jobid %d', 18, -1, @realchildeventid, @jobid)
		RETURN -1 
	END

END



IF (@agtmsg IS NOT NULL)
BEGIN
	UPDATE dbo.EventDetail
		SET AgentMsgshort = NULL, AgentMsglong = NULL
		WHERE EventID=@realchildeventid
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION IncrementEventCount
		COMMIT TRANSACTION IncrementEventCount
		exec master..nqp_sp_error @pidx
		RAISERROR('IncrementEventCount: failed to reset EventDetail.AgentMsg, child eventid %d',18,-1,@realchildeventid)
		RETURN -1
	END
END

IF (@agtmsg_len <=255 AND @agtmsg_len <> 0)
BEGIN
	UPDATE dbo.EventDetail SET AgentMsgshort = CONVERT(VARCHAR(255),@agtmsg) WHERE EventID=@realchildeventid
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION IncrementEventCount
		COMMIT TRANSACTION IncrementEventCount
		exec master..nqp_sp_error @pidx
		RAISERROR('IncrementEventCount: failed to update EventDetail.AgentMsgshort, child eventid %d',18,-1,@realchildeventid)
		RETURN -1
	END
END
ELSE IF (@agtmsg_len > 255 AND @agtmsg_len <> 0)
BEGIN
	DECLARE @d varbinary(16)
	SELECT @d = TEXTPTR(AgentMsglong) FROM dbo.EventDetail WHERE EventID=@realchildeventid
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION IncrementEventCount
		COMMIT TRANSACTION IncrementEventCount 
		exec master..nqp_sp_error @pidx
		RAISERROR('IncrementEventCount: failed to select EventDetail.AgentMsglong; eventid %d',18,-1,@realchildeventid)
		RETURN -1
	END
	UPDATETEXT dbo.EventDetail.AgentMsglong @d 0 NULL WITH LOG @agtmsg
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION IncrementEventCount
		COMMIT TRANSACTION IncrementEventCount 
		exec master..nqp_sp_error @pidx
		RAISERROR('IncrementEventCount: failed to update EventDetail.AgentMsglong for eventid %d',18,-1,@realchildeventid)
		RETURN -1
	END
END

IF ((@status&0xFF=0 OR @status&0xFF=2) AND @ec_cfg = 0) OR (@ec_cfg = 1) OR (@ec_cfg=2 and @status&0xFF=0)

BEGIN
	
	
	EXEC @rc = dbo.UpdateEventCountEx @objid, @severity, @increment
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION IncrementEventCount
		COMMIT TRANSACTION IncrementEventCount
		exec master..nqp_sp_error @pidx
		RAISERROR('IncrementEventCount: failed to update eventcount of objid',18,-1,@objid) 
		RETURN -1
	END
END

IF ((@status&0xFF=1) AND @ec_cfg = 0)
BEGIN
	
	SELECT @occurrence=@occurrence+@increment
	EXEC @rc = dbo.UpdateEventCountEx @objid, @severity, @occurrence
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION IncrementEventCount
		COMMIT TRANSACTION IncrementEventCount
		exec master..nqp_sp_error @pidx
		RAISERROR('IncrementEventCount: failed to update eventcount of objid',18,-1,@objid) 
		RETURN -1
	END
END




DECLARE @p_update int, @p_stat int

SELECT @p_update = CASE WHEN (SELECT Severity FROM dbo.Event WHERE EventID=@parenteventid)>=@severity OR (SELECT Status&0xFF FROM dbo.Event WHERE EventID=@parenteventid)=2 THEN 1 ELSE 0 END

IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION IncrementEventCount
	COMMIT TRANSACTION IncrementEventCount 
	exec master..nqp_sp_error @pidx
	RAISERROR('IncrementEventCount: failed to select Event; eventid %d',18,-1,@parenteventid)
	RETURN -1
END

SELECT @p_stat=Status & 0xFFFFFF00 
	FROM dbo.Event
	WHERE EventID=@parenteventid
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION IncrementEventCount
	COMMIT TRANSACTION IncrementEventCount 
	exec master..nqp_sp_error @pidx
	RAISERROR('IncrementEventCount: failed to select Event; eventid %d',18,-1,@parenteventid)
	RETURN -1
END

UPDATE dbo.Event
	SET	Occurrence = Occurrence+@increment,
	Status = CASE @statflg WHEN 0 THEN Status ELSE @p_stat END,
	Severity = CASE @p_update WHEN 1 THEN @severity ELSE Severity END,
	EventMsg = CASE @p_update WHEN 1 THEN @eventmsg ELSE EventMsg END,
	LastOccurTime = CASE WHEN LastOccurTime>@lastoccurtime THEN LastOccurTime ELSE @lastoccurtime END,
	ObjID = CASE @p_update WHEN 1 THEN @objid ELSE ObjID END,
	ModificationTime=@mt
	WHERE EventID=@parenteventid

IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION IncrementEventCount 
	COMMIT TRANSACTION IncrementEventCount 
	exec master..nqp_sp_error @pidx
	RAISERROR('IncrementEventCount: failed to update eventcount of parent eventid %d',18,-1,@parenteventid) 
	RETURN -1
END

IF (@p_update=1)
BEGIN
	UPDATE dbo.EventDetail
		SET	TypeObjName = (SELECT TypeObjName FROM dbo.EventDetail WHERE EventID=@realchildeventid)
		
		
		WHERE EventID=@parenteventid
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION IncrementEventCount 
		COMMIT TRANSACTION IncrementEventCount 
		exec master..nqp_sp_error @pidx
		RAISERROR('IncrementEventCount: failed to update eventcount of parent eventid %d',18,-1,@parenteventid)
		RETURN -1
	END
END


IF (@progautoacksev > 0) 
BEGIN
	IF (@severity > @progautoacksev)
	BEGIN
		
		select @status=Status
			from  dbo.Event
		 	WHERE EventID = @realchildeventid
		IF (@@ERROR<>0)
		BEGIN
			ROLLBACK TRANSACTION IncrementEventCount
			COMMIT TRANSACTION IncrementEventCount 
			exec master..nqp_sp_error @pidx
			RAISERROR('IncrementEventCount: failed to select Event; eventid %d',18,-1,@realchildeventid)
			RETURN -1
		END

		if (@status<2)	 
		BEGIN
		

		 	EXEC @rc = dbo.UpdateEventStatusEx @realchildeventid, 2, 0, @actualstatus out, 1
			IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
			BEGIN
				IF (@nq_debug = 1)
				BEGIN
					EXEC dbo.verifyEvent @realchildeventid, 'IncrementEventCount calls UpdateEventStatusEx and error out'
				END
				ROLLBACK TRANSACTION IncrementEventCount 
				COMMIT TRANSACTION IncrementEventCount 
				exec master..nqp_sp_error @pidx
				RAISERROR('IncrementEventCount: failed to auto-ack, eventid %d',18,-1,@realchildeventid)
				RETURN -1
			END
		END
	END
END

IF (@nq_debug = 1)
BEGIN
	EXEC dbo.verifyEvent @childeventid, 'IncrementEventCount calls UpdateEventStatusEx before Commit'
	if (@@trancount = 0) 
	BEGIN
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
END

COMMIT TRANSACTION IncrementEventCount
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


