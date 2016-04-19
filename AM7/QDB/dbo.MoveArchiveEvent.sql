IF OBJECT_ID ( 'dbo.MoveArchiveEvent', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[MoveArchiveEvent]
GO


CREATE PROCEDURE [dbo].[MoveArchiveEvent]
	@eventid int,
	@hint int,	
	@batch int = 0
WITH ENCRYPTION
AS

DECLARE @rc int, @mt int, @now int, @parenteventid int, @time int, @actualstatus int
DECLARE @g_archive int, @g_archivecfg int, @g_archivecfgval int

DECLARE @nq_debug int
EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	RAISERROR('failed dbo.GetGlobalPref 9999.', 18, -1)
	RETURN -1
END

IF (@eventid IS NOT NULL)
BEGIN
  SELECT @parenteventid = ParentEventID FROM dbo.Event (NOLOCK) WHERE EventID=@eventid AND Status&0x80000000=0
  IF (@@ROWCOUNT <> 1)
  BEGIN
    IF (@batch=0 OR @nq_debug=1)
      RAISERROR('MoveArchiveEvent: invalid eventid %d',18,-1,@eventid)
    RETURN -1
  END
END

IF ((SELECT val from dbo.GlobalPref WHERE id = 23 )=0)
  RETURN 0


SELECT @g_archivecfg = val from dbo.GlobalPref WHERE id = 24 
SELECT @g_archivecfgval = val from dbo.GlobalPref WHERE id = 25 

EXEC master..nq_time @mt output
EXEC master..nq_now @now output

CREATE TABLE #mae (id int)
IF (@@ERROR<>0)
BEGIN
  IF (@batch=0 OR @nq_debug=1)
    RAISERROR('MoveArchiveEvent: failed to create table #mae',18,-1)
  RETURN -1
END


IF (@hint&1 = 1 AND @g_archivecfg = 0)
BEGIN
  TRUNCATE TABLE #mae
  IF (@eventid IS NOT NULL)
  BEGIN
    IF (@parenteventid IS NULL)
    BEGIN
		
		INSERT INTO #mae (id)
			SELECT EventID
			FROM dbo.Event
			WHERE (EventID = @eventid OR ParentEventID = @eventid)
				   AND Status&0x800000FF = 2
		IF (@@ERROR<>0)
		BEGIN
		  IF (@batch=0 OR @nq_debug=1)
			RAISERROR('MoveArchiveEvent: failed to insert #mae, eventid %d',18,-1, @eventid)
		  RETURN -1
		END
	END
	ELSE
	BEGIN
		 
	
	DECLARE @count int
	Select @count = Count(*) from dbo.Event where ParentEventID=@parenteventid and  Status & 0x80000000 = 0
       
	IF( @count=1)
	BEGIN
		
		INSERT INTO #mae (id)
			SELECT EventID
			FROM dbo.Event
			WHERE EventID =@parenteventid
			 AND Status&0x800000FF = 2	  
	END
	IF (@@ERROR<>0)
		BEGIN
		  IF (@batch=0 OR @nq_debug=1)
			RAISERROR('MoveArchiveEvent: failed to First insert #mae, eventid %d',18,-1, @eventid)
		  RETURN -1
		End
         
		INSERT INTO #mae (id)
			SELECT EventID
			FROM dbo.Event
			WHERE EventID = @eventid
				  AND Status&0x800000FF = 2
		IF (@@ERROR<>0)
		BEGIN
		  IF (@batch=0 OR @nq_debug=1)
			RAISERROR('MoveArchiveEvent: failed to insert #mae, eventid %d',18,-1, @eventid)
		  RETURN -1
		END
	END
  END
  ELSE
  BEGIN
	
	INSERT INTO #mae (id)
		SELECT EventID
		FROM dbo.Event
		WHERE Status&0x800000FF = 2
	IF (@@ERROR<>0)
	BEGIN
	  IF (@batch=0 OR @nq_debug=1)
		RAISERROR('MoveArchiveEvent: failed to insert #mae, eventid %d',18,-1, @eventid)
	  RETURN -1
	END
  END

  IF ((SELECT COUNT(*) FROM #mae)>0)
  BEGIN
	  INSERT INTO dbo.ArchiveEvent(EventID,ParentEventID,JobID,Status,LastOccurTime,ObjID,
		MachineObjID,MachineName,KSName,Severity,EventMsg,Occurrence,IconID,
		ChildComment,ModificationTime,InsertTime,RootSrvObjID,QDW_Flag)
		SELECT EventID,ParentEventID,JobID,Status,LastOccurTime,ObjID,MachineObjID,
			MachineName,KPName,Severity,EventMsg,Occurrence,IconID,ChildComment,
			ModificationTime,@now,RootSrvObjID,QDW_Flag
			FROM dbo.Event,#mae  
			WHERE EventID = id
	  IF (@@ERROR<>0)
	  BEGIN
		IF (@batch=0 OR @nq_debug=1)
		  RAISERROR('MoveArchiveEvent: failed to insert into ArchiveEvent, eventid %d',18,-1,@eventid)
		RETURN -1
	  END

	  INSERT INTO dbo.ArchiveEventDetail(EventID,DropKPObjID,FirstOccurTime,UserStatusID,
		TypeObjName, Comment,ActionIdxString,AgentMsgshort,
		AgentMsglong,AckTime,AckUserID,AJobID)
		SELECT D.EventID,D.DropKPObjID,D.FirstOccurTime,D.UserStatusID,
			D.TypeObjName, D.Comment, D.ActionIdxString,D.AgentMsgshort,
			D.AgentMsglong,D.AckTime,D.AckUserID,D.AJobID
			FROM dbo.EventDetail D, #mae
			WHERE D.EventID = id
	  IF (@@ERROR<>0)
	  BEGIN
		IF (@batch=0 OR @nq_debug=1)
		  RAISERROR('MoveArchiveEvent: failed to insert into ArchiveEventDetail, eventid %d',18,-1,@eventid)
		RETURN -1
	  END

	  
	  DELETE dbo.EventDetailAction
		FROM #mae
		WHERE EventID = id
	  IF (@@ERROR <> 0)
	  BEGIN
		IF (@batch=0 OR @nq_debug=1)
		  RAISERROR('MoveArchiveEvent: failed to delete EventDetailAction, event %d',18, -1,@eventid)
		RETURN -1
	  END

	  DELETE dbo.EventDetail
		FROM #mae
		WHERE EventID = id
	  IF (@@ERROR <> 0)
	  BEGIN
		IF (@batch=0 OR @nq_debug=1)
		  RAISERROR('MoveArchiveEvent: failed to delete EventDetail, event %d',18, -1,@eventid)
		RETURN -1
	  END

	  UPDATE dbo.Event
		SET Status = Status|0x80000000
		FROM #mae
		WHERE EventID = id
	  IF (@@ERROR <> 0)
	  BEGIN
		IF (@batch=0 OR @nq_debug=1)
		  RAISERROR('MoveArchiveEvent: failed to update event %d',18, -1,@eventid)
		RETURN -1
	  END
  END
END

IF (@hint&2 = 2 AND (@g_archivecfg = 0x10 OR @g_archivecfg = 0x11))
BEGIN
  SELECT @time = CASE @g_archivecfg 
					WHEN 0x10 THEN @g_archivecfgval * 60 * 60 
					ELSE @g_archivecfgval * 24 * 60 * 60
				  END

  TRUNCATE TABLE #mae
  IF (@eventid IS NOT NULL)
  BEGIN
    IF (@parenteventid IS NULL)
    BEGIN
		
		INSERT INTO #mae (id)
			SELECT EventID
			FROM dbo.Event
			WHERE (EventID = @eventid OR ParentEventID = @eventid)
				   AND Status&0x800000FF = 0
				   AND LastOccurTime <= @now - @time
		IF (@@ERROR<>0)
		BEGIN
		  IF (@batch=0 OR @nq_debug=1)
			RAISERROR('MoveArchiveEvent: failed to insert #mae, eventid %d',18,-1, @eventid)
		  RETURN -1
		END
	END
	ELSE
	BEGIN
		
		INSERT INTO #mae (id)
			SELECT EventID
			FROM dbo.Event
			WHERE EventID = @eventid
				  AND Status&0x800000FF = 0
				  AND LastOccurTime <= @now - @time
		IF (@@ERROR<>0)
		BEGIN
		  IF (@batch=0 OR @nq_debug=1)
			RAISERROR('MoveArchiveEvent: failed to insert #mae, eventid %d',18,-1, @eventid)
		  RETURN -1
		END
	END
  END
  ELSE
  BEGIN
	
	INSERT INTO #mae (id)
		SELECT EventID
		FROM dbo.Event
		WHERE Status&0x800000FF = 0
		   AND LastOccurTime <= @now - @time
		   ORDER BY EventID
	IF (@@ERROR<>0)
	BEGIN
	  IF (@batch=0 OR @nq_debug=1)
		RAISERROR('MoveArchiveEvent: failed to insert #mae, eventid %d',18,-1, @eventid)
	  RETURN -1
	END
  END







  IF ((SELECT COUNT(*) FROM #mae) > 0) 
  BEGIN
    
    
    
	
	
	
	
	
	
	
	
	
	INSERT INTO dbo.ArchiveEvent(EventID,ParentEventID,JobID,Status,LastOccurTime,ObjID,
		MachineObjID,MachineName,KSName,Severity,EventMsg,Occurrence,IconID,
		ChildComment,ModificationTime,InsertTime,RootSrvObjID,QDW_Flag)
		SELECT EventID,ParentEventID,JobID,Status,LastOccurTime,ObjID,MachineObjID,
			MachineName,KPName,Severity,EventMsg,Occurrence,IconID,ChildComment,
			ModificationTime,@now,RootSrvObjID,QDW_Flag
			FROM dbo.Event,#mae  
			WHERE EventID = id
	  IF (@@ERROR<>0)
	  BEGIN
		IF (@batch=0 OR @nq_debug=1)
		  RAISERROR('MoveArchiveEvent: failed to insert into ArchiveEvent, eventid %d',18,-1,@eventid)
		RETURN -1
	  END

	  INSERT INTO dbo.ArchiveEventDetail(EventID,DropKPObjID,FirstOccurTime,UserStatusID,
		TypeObjName, Comment, ActionIdxString,AgentMsgshort,
		AgentMsglong,AckTime,AckUserID,AJobID)
		SELECT D.EventID,D.DropKPObjID,D.FirstOccurTime,D.UserStatusID,
			D.TypeObjName, D.Comment, D.ActionIdxString,D.AgentMsgshort,
			D.AgentMsglong,D.AckTime,D.AckUserID,D.AJobID
			FROM dbo.EventDetail D, #mae
			WHERE D.EventID = id
	  IF (@@ERROR<>0)
	  BEGIN
		IF (@batch=0 OR @nq_debug=1)
		  RAISERROR('MoveArchiveEvent: failed to insert into ArchiveEventDetail, eventid %d',18,-1,@eventid)
		RETURN -1
	  END

	  
	  DELETE dbo.EventDetailAction
		FROM #mae
		WHERE EventID = id
	  IF (@@ERROR <> 0)
	  BEGIN
		IF (@batch=0 OR @nq_debug=1)
		  RAISERROR('MoveArchiveEvent: failed to delete EventDetailAction, event %d',18, -1,@eventid)
		RETURN -1
	  END

	  DELETE dbo.EventDetail
		FROM #mae
		WHERE EventID = id
	  IF (@@ERROR <> 0)
	  BEGIN
		IF (@batch=0 OR @nq_debug=1)
		  RAISERROR('MoveArchiveEvent: failed to delete EventDetail, event %d',18, -1,@eventid)
		RETURN -1
	  END

	  UPDATE dbo.Event
		SET Status = Status|0x80000000
		FROM #mae
		WHERE EventID = id
	  IF (@@ERROR <> 0)
	  BEGIN
		IF (@batch=0 OR @nq_debug=1)
		  RAISERROR('MoveArchiveEvent: failed to update event %d',18, -1,@eventid)
		RETURN -1
	  END



  END
END

IF (@hint&4 = 4 AND (@g_archivecfg = 0x20 OR @g_archivecfg = 0x21))
BEGIN
  SELECT @time= CASE @g_archivecfg 
				WHEN 0x20 THEN @g_archivecfgval * 60 * 60 
				ELSE @g_archivecfgval * 24 * 60 * 60 END

  TRUNCATE TABLE #mae
  IF (@eventid IS NOT NULL)
  BEGIN
    IF (@parenteventid IS NULL)
    BEGIN
		
		INSERT INTO #mae (id)
			SELECT E.EventID
			FROM dbo.Event E (NOLOCK), dbo.EventDetail D (NOLOCK)
			WHERE E.EventID = D.EventID
			       AND (E.EventID = @eventid OR E.ParentEventID = @eventid)
				   AND E.Status&0x800000FF = 2
				
				 
				   AND E.LastOccurTime <= @now - @time
					
				   AND E.EventID NOT IN (SELECT Id from #excludeparent)
		IF (@@ERROR<>0)
		BEGIN
		  IF (@batch=0 OR @nq_debug=1)
			RAISERROR('MoveArchiveEvent: failed to insert #mae, eventid %d',18,-1, @eventid)
		  RETURN -1
		END
	END
	ELSE
	BEGIN
		
		INSERT INTO #mae (id)
			SELECT E.EventID
			FROM dbo.Event E (NOLOCK), dbo.EventDetail D (NOLOCK)
			WHERE E.EventID = D.EventID
			      AND E.EventID = @eventid
				  AND E.Status&0x800000FF = 2
				
				
				  AND E.LastOccurTime <= @now - @time
		IF (@@ERROR<>0)
		BEGIN
		  IF (@batch=0 OR @nq_debug=1)
			RAISERROR('MoveArchiveEvent: failed to insert #mae, eventid %d',18,-1, @eventid)
		  RETURN -1
		END
	END
  END
  ELSE
  BEGIN
	
	INSERT INTO #mae (id)
		SELECT E.EventID
		 FROM dbo.Event E (NOLOCK), dbo.EventDetail D (NOLOCK)
			WHERE E.EventID = D.EventID
		     AND E.Status&0x800000FF = 2
			
			
			  AND E.LastOccurTime <= @now - @time
	IF (@@ERROR<>0)
	BEGIN
	  IF (@batch=0 OR @nq_debug=1)
		RAISERROR('MoveArchiveEvent: failed to insert #mae, eventid %d',18,-1, @eventid)
	  RETURN -1
	END
  END

  IF ((SELECT COUNT(*) FROM #mae)>0)
  BEGIN
	  INSERT INTO dbo.ArchiveEvent(EventID,ParentEventID,JobID,Status,LastOccurTime,ObjID,
		MachineObjID,MachineName,KSName,Severity,EventMsg,Occurrence,IconID,
		ChildComment,ModificationTime,InsertTime,RootSrvObjID,QDW_Flag)
		SELECT EventID,ParentEventID,JobID,Status,LastOccurTime,ObjID,MachineObjID,
			MachineName,KPName,Severity,EventMsg,Occurrence,IconID,ChildComment,
			ModificationTime,@now,RootSrvObjID,QDW_Flag
			FROM dbo.Event,#mae  
			WHERE EventID = id
	  IF (@@ERROR<>0)
	  BEGIN
		IF (@batch=0 OR @nq_debug=1)
		  RAISERROR('MoveArchiveEvent: failed to insert into ArchiveEvent, eventid %d',18,-1,@eventid)
		RETURN -1
	  END

	  INSERT INTO dbo.ArchiveEventDetail(EventID,DropKPObjID,FirstOccurTime,UserStatusID,
		TypeObjName, Comment, ActionIdxString,AgentMsgshort,
		AgentMsglong,AckTime,AckUserID,AJobID)
		SELECT D.EventID,D.DropKPObjID,D.FirstOccurTime,D.UserStatusID,
			D.TypeObjName, D.Comment, D.ActionIdxString,D.AgentMsgshort,
			D.AgentMsglong,D.AckTime,D.AckUserID,D.AJobID
			FROM dbo.EventDetail D, #mae
			WHERE D.EventID = id
	  IF (@@ERROR<>0)
	  BEGIN
		IF (@batch=0 OR @nq_debug=1)
		  RAISERROR('MoveArchiveEvent: failed to insert into ArchiveEventDetail, eventid %d',18,-1,@eventid)
		RETURN -1
	  END

	  
	  DELETE dbo.EventDetailAction
		FROM #mae
		WHERE EventID = id
	  IF (@@ERROR <> 0)
	  BEGIN
		IF (@batch=0 OR @nq_debug=1)
		  RAISERROR('MoveArchiveEvent: failed to delete EventDetailAction, event %d',18, -1,@eventid)
		RETURN -1
	  END

	  DELETE dbo.EventDetail
		FROM #mae
		WHERE EventID = id
	  IF (@@ERROR <> 0)
	  BEGIN
		IF (@batch=0 OR @nq_debug=1)
		  RAISERROR('MoveArchiveEvent: failed to delete EventDetail, event %d',18, -1,@eventid)
		RETURN -1
	  END

	  UPDATE dbo.Event
		SET Status = Status|0x80000000
		FROM #mae
		WHERE EventID = id
	  IF (@@ERROR <> 0)
	  BEGIN
		IF (@batch=0 OR @nq_debug=1)
		  RAISERROR('MoveArchiveEvent: failed to update event %d',18, -1,@eventid)
		RETURN -1
	  END
  END
END

IF (@hint&8 = 8 AND @g_archivecfg = 0x30)
BEGIN
  TRUNCATE TABLE #mae
  IF (@eventid IS NOT NULL)
  BEGIN
    IF (@parenteventid IS NULL)
    BEGIN
		
		INSERT INTO #mae (id)
			SELECT EventID
			FROM dbo.Event
			WHERE (EventID = @eventid OR ParentEventID = @eventid)
				  AND Status&0x800000FF = 2
				  AND Severity > @g_archivecfgval
		IF (@@ERROR<>0)
		BEGIN
		  IF (@batch=0 OR @nq_debug=1)
			RAISERROR('MoveArchiveEvent: failed to insert #mae, eventid %d',18,-1, @eventid)
		  RETURN -1
		END
	END
	ELSE
	BEGIN
		
		INSERT INTO #mae (id)
			SELECT EventID
			FROM dbo.Event
			WHERE EventID = @eventid
				  AND Status&0x800000FF = 2
				  AND Severity > @g_archivecfgval
		IF (@@ERROR<>0)
		BEGIN
		  IF (@batch=0 OR @nq_debug=1)
			RAISERROR('MoveArchiveEvent: failed to insert #mae, eventid %d',18,-1, @eventid)
		  RETURN -1
		END
	END
  END
  ELSE
  BEGIN
	
	INSERT INTO #mae (id)
		SELECT EventID
		FROM dbo.Event
		WHERE Status&0x800000FF = 2
			  AND Severity > @g_archivecfgval
	IF (@@ERROR<>0)
	BEGIN
	  IF (@batch=0 OR @nq_debug=1)
		RAISERROR('MoveArchiveEvent: failed to insert #mae, eventid %d',18,-1, @eventid)
	  RETURN -1
	END
  END

  IF ((SELECT COUNT(*) FROM #mae)>0)
  BEGIN
	  INSERT INTO dbo.ArchiveEvent(EventID,ParentEventID,JobID,Status,LastOccurTime,ObjID,
		MachineObjID,MachineName,KSName,Severity,EventMsg,Occurrence,IconID,
		ChildComment,ModificationTime,InsertTime,RootSrvObjID,QDW_Flag)
		SELECT EventID,ParentEventID,JobID,Status,LastOccurTime,ObjID,MachineObjID,
			MachineName,KPName,Severity,EventMsg,Occurrence,IconID,ChildComment,
			ModificationTime,@now,RootSrvObjID,QDW_Flag
			FROM dbo.Event,#mae  
			WHERE EventID = id
	  IF (@@ERROR<>0)
	  BEGIN
		IF (@batch=0 OR @nq_debug=1)
		  RAISERROR('MoveArchiveEvent: failed to insert into ArchiveEvent, eventid %d',18,-1,@eventid)
		RETURN -1
	  END

	  INSERT INTO dbo.ArchiveEventDetail(EventID,DropKPObjID,FirstOccurTime,UserStatusID,
		TypeObjName, Comment, ActionIdxString,AgentMsgshort,
		AgentMsglong,AckTime,AckUserID,AJobID)
		SELECT D.EventID,D.DropKPObjID,D.FirstOccurTime,D.UserStatusID,
			D.TypeObjName, D.Comment, D.ActionIdxString,D.AgentMsgshort,
			D.AgentMsglong,D.AckTime,D.AckUserID,D.AJobID
			FROM dbo.EventDetail D, #mae
			WHERE D.EventID = id
	  IF (@@ERROR<>0)
	  BEGIN
		IF (@batch=0 OR @nq_debug=1)
		  RAISERROR('MoveArchiveEvent: failed to insert into ArchiveEventDetail, eventid %d',18,-1,@eventid)
		RETURN -1
	  END

	  
	  DELETE dbo.EventDetailAction
		FROM #mae
		WHERE EventID = id
	  IF (@@ERROR <> 0)
	  BEGIN
		IF (@batch=0 OR @nq_debug=1)
		  RAISERROR('MoveArchiveEvent: failed to delete EventDetailAction, event %d',18, -1,@eventid)
		RETURN -1
	  END

	  DELETE dbo.EventDetail
		FROM #mae
		WHERE EventID = id
	  IF (@@ERROR <> 0)
	  BEGIN
		IF (@batch=0 OR @nq_debug=1)
		  RAISERROR('MoveArchiveEvent: failed to delete EventDetail, event %d',18, -1,@eventid)
		RETURN -1
	  END

	  UPDATE dbo.Event
		SET Status = Status|0x80000000
		FROM #mae
		WHERE EventID = id
	  IF (@@ERROR <> 0)
	  BEGIN
		IF (@batch=0 OR @nq_debug=1)
		  RAISERROR('MoveArchiveEvent: failed to update event %d',18, -1,@eventid)
		RETURN -1
	  END
  END
END

DROP TABLE #mae

RETURN 0


GO


