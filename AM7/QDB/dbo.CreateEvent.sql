IF OBJECT_ID ( 'dbo.CreateEvent', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateEvent]
GO


CREATE PROCEDURE [dbo].[CreateEvent]
	@eventid int output,
	@parenteventid int output,
	@jobid int,
	@machineobjid int,
	@occurtime int,
	@userstatusid int,
	@typename varchar(40), 
	@objname varchar(128), 
	@pathdelim char(1),
	@severity int,
	@eventmsg varchar(255), 
	@actionmsg varchar(255), 
	@occurrence int output,
	@agtmsg text,
	@value float,
	@ajobid int, 
	@enableEC int = 0,	
	@evtstatus int = 0, 
	@aidx_cnt int = 0, 
	@actidx varchar(255) = NULL,
	@kpname varchar(256) = NULL,
	@ElementID	nvarchar(255)  = NULL,		
	@XMLData	ntext = NULL, 	
	@SCFlag		int =0	
WITH ENCRYPTION
AS






SET NOCOUNT ON
IF ((@machineobjid IS NULL) AND (@jobid IS NULL))
BEGIN
	RAISERROR('CreateEvent: machineobjid and jobid can''t be null at the same time',18,-1)
	RETURN -2
END
DECLARE @stime int, @pidx int, @agtmsg_len int, @oldstatus int, @oldseverity int,
	@progautoacksev int, @now int,	@actualstatus int, @evt_aud int, @dispproxyval int
DECLARE @myerror int, @myrowcount int, @MDretval int
exec master..nqp_sp_try 'CreateEvent', @pidx output, @stime output


IF @XMLData IS Not Null
Begin
	
	
	exec @MDretval = dbo.MetaDataDiscovery @machineobjid, @jobid, @XMLData 
	if @MDretval < 0 
	Begin
		RAISERROR('CreateEvent: MetaDataDiscovery failed for machine : %d, job: %d',18,-1, @machineobjid, @jobid)
		exec master..nqp_sp_error @pidx
		RETURN @MDretval
	End

		
	declare @val varchar(20), @idoc int
	EXEC sp_xml_preparedocument @idoc OUTPUT, @XMLData
	SELECT    @val = UPPER(Val)
		FROM       OPENXML (@idoc, N'/APPMANAGER/METADATA_TYPE/DO_EVENT') 
		WITH (	Val    nVarchar(5) N'@VAL')

	EXEC sp_xml_removedocument @idoc  
	IF @val =N'NO'
	   BEGIN	
		exec master..nqp_sp_done @pidx, @stime 
		RETURN @MDretval
	   END
	ELSE
	  IF @val <> N'YES'		
	   Begin
		RAISERROR('CreateEvent: DO_EVENT tag  not found in Metadata XML',18,-1)
		exec master..nqp_sp_error @pidx
		RETURN -1
    	   End

End



Declare @depjobid int, @ret int, @masterjobid int
Set @depjobid =@jobid
Exec @ret = dbo.GetMasterJobID @jobid, @masterjobid output
IF @masterjobid is NOT NULL
	Set @jobid = @masterjobid
ELSE
	Set @depjobid = NULL




SELECT @agtmsg_len=DATALENGTH(@agtmsg),@occurrence=1
DECLARE @temprc int

SELECT @oldstatus = 0xFFFFFFFF, @oldseverity = 0

EXEC @temprc = dbo.GetGlobalPref 71, @progautoacksev output
IF (@@ERROR<>0 OR @temprc<>0 OR @temprc IS NULL)
BEGIN
	RAISERROR('CreateEvent: dbo.GetGlobalPref 71',18,-1)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

EXEC @temprc = dbo.GetGlobalPref 72 , @evt_aud output
IF (@@ERROR<>0 OR @temprc<>0 OR @temprc IS NULL)
BEGIN
	RAISERROR('CreateEvent: dbo.GetGlobalPref 71',18,-1)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

DECLARE @nq_debug int
EXEC @temprc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @temprc<>0 OR @temprc IS NULL)
BEGIN 
	RAISERROR('failed dbo.GetGlobalPref 9999.', 18, -1)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

BEGIN TRANSACTION CreateEvent
SAVE TRANSACTION CreateEvent

exec dbo.GetEventLock	
DECLARE @mt int, @machinename varchar(128),
	@objid int, @p_severity int, @p_eventmsg varchar(255), @p_actionmsg varchar(255),
	@p_typeobjname varchar(169), @typeobjname varchar(169), @p_status int, @srvobjid int,
	@p_objid int, @p_srvobjid int,@c_occurrence int, @rc int, @p_iconid int, @iconid int, 
	@dropkpobjid int, @operation varchar(40)

EXEC master..nq_time @mt output

IF (@jobid IS NULL)
BEGIN
	
	SELECT @kpname = '*', @dropkpobjid=@machineobjid
	SELECT @machinename=Name,
		@p_iconid=CASE TypeID WHEN 2 THEN 13  ELSE 32  END

		FROM dbo.Object (NOLOCK)
		WHERE ObjID=@machineobjid 
		AND TypeID in (SELECT TypeID from dbo.fnListAllMachineType(0) )
	
		AND Status&0x08000000=0 
	IF (@@ROWCOUNT <> 1) 
	BEGIN
		ROLLBACK TRANSACTION CreateEvent
		COMMIT TRANSACTION CreateEvent
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateEvent: invalid machineobjid %d', 18, -1, @machineobjid)
		RETURN -1
	END
END
ELSE IF (@jobid < 0)
BEGIN  
	
	

	SELECT @dropkpobjid= MIN(A.RootSrvObjID), 
		@p_iconid = MIN(B.IconID)
		FROM dbo.Object A (NOLOCK), dbo.ObjectType B (NOLOCK) 
		WHERE A.RootMachineObjID = @machineobjid
		AND A.TypeID = B.TypeID
		AND B.Name = @typename

		AND A.Status&0x08000000 = 0
	IF (@dropkpobjid IS NULL) OR (@p_iconid IS NULL) OR (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION CreateEvent
		COMMIT TRANSACTION CreateEvent
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateEvent: unable to calculate @dropkpobjid for typename = %s and mabhineobjid = %d', 18, -1, @typename, @machineobjid)
		RETURN -1
	END
	SELECT @machinename=Name
		FROM dbo.Object (NOLOCK)
		WHERE ObjID=@machineobjid 
		AND TypeID in (SELECT TypeID from dbo.fnListAllMachineType(0) )
		
		AND Status&0x08000000=0 
	IF (@@ROWCOUNT <> 1) 
	BEGIN
		ROLLBACK TRANSACTION CreateEvent
		COMMIT TRANSACTION CreateEvent
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateEvent: invalid machineobjid %d', 18, -1, @machineobjid)
		RETURN -1
	END
END
ELSE
BEGIN
	
	DECLARE @proxymachinename varchar(128)

	
	IF (@machineobjid IS NULL AND @typename IN (SELECT TypeName From dbo.fnListAllMachineType(0)) )

	BEGIN
		SET @proxymachinename=@objname
	END
	ELSE
	BEGIN
		SET @proxymachinename=NULL
	END	

	SELECT @kpname=KSName, @p_iconid=IconID, @machineobjid=MachineObjID,@dropkpobjid=DropKPObjID FROM dbo.Job (NOLOCK) WHERE JobID=@jobid AND Status&0x08000000=0
	
	IF (@@ROWCOUNT <> 1)
	BEGIN
		ROLLBACK TRANSACTION CreateEvent
		COMMIT TRANSACTION CreateEvent
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateEvent: invalid jobid %d', 18, -1, @jobid)
		RETURN -1011 
	END

        SELECT @dispproxyval = val FROM dbo.GlobalPref WHERE id = 174 
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION CreateEvent
		COMMIT TRANSACTION CreateEvent
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateEvent: dbo.GetGlobalPref 174', 18, -1)
		RETURN -1 
	END
	IF (@proxymachinename IS NOT NULL AND @dispproxyval = 1)
	BEGIN
		
		SELECT @machinename=@proxymachinename FROM dbo.Object (NOLOCK) WHERE Name=@proxymachinename AND
 		TypeID IN (SELECT TypeID From dbo.fnListAllMachineType(0)) AND Status&0x08000000=0
		
		IF ( @@ROWCOUNT = 0 ) 
			BEGIN
			Declare @str5 varchar(128), @str8 varchar(128), @machtype  int
			
			SELECT @str5=String5, @str8=String8 , @machtype=  Case TypeID When 2 Then 0 ELSE 1 END 
				FROM dbo.Object (NOLOCK) WHERE ObjID=@machineobjid AND (TypeID=2 OR TypeID=16) AND Status&0x08000000=0
			
			
			exec @rc = dbo.CreateConnectorMachine @machineobjid, @proxymachinename, 'AppManager Proxy Events',
					             NULL,
					             NULL,
					             NULL,
					            @machtype ,       
					             NULL,
					             NULL,
					             NULL,
					             NULL,
					            @str5 ,
					             NULL,
					             NULL,
					            @str8 
			IF (@rc <>0)
			BEGIN 
				ROLLBACK TRANSACTION CreateEvent
				COMMIT TRANSACTION CreateEvent
				exec master..nqp_sp_error @pidx
				RAISERROR('CreateEvent: Error creating remote machine for %s', 18, -1, @proxymachinename)
				RETURN -1
			END
			
		END
		SELECT @machinename=@proxymachinename 
	END
	ELSE
	BEGIN
		SELECT @machinename=Name FROM dbo.Object (NOLOCK) WHERE ObjID=@machineobjid 
		AND TypeID IN (SELECT TypeID from dbo.fnListAllMachineType(0) )
		
		AND Status&0x08000000=0
	END

	IF (@@ROWCOUNT <> 1)
	BEGIN
		ROLLBACK TRANSACTION CreateEvent
		COMMIT TRANSACTION CreateEvent
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateEvent: invalid machineobjid %d, valid jobid %d', 18, -1, @machineobjid, @jobid)
		RETURN -1
	END
END



IF (@typename IS NULL OR @objname IS NULL)
	SELECT @objid=@machineobjid, @srvobjid=@machineobjid, @objname=NULL, @iconid=13 , @typeobjname=NULL
ELSE
BEGIN
	IF (SUBSTRING(@objname,1,1) = '#')
	BEGIN
		
		DECLARE @str_obj varchar(128), @tmp_objname varchar(128)

		SELECT @str_obj = SUBSTRING(@objname,2,CHARINDEX(@pathdelim,@objname)-2)


		EXEC dbo.GetLeadingInteger @str_obj, @objid output
		IF (@objid IS NULL) GOTO NOTOBJID 

		SELECT @iconid=T.IconID, @tmp_objname=O.Name, @srvobjid=O.RootSrvObjID
			FROM dbo.ObjectType T (NOLOCK), dbo.Object O (NOLOCK)
			WHERE O.ObjID=@objid AND O.TypeID=T.TypeID AND T.Name=@typename AND O.RootMachineObjID=@machineobjid AND O.Status&0x08000000=0
		IF (@@ROWCOUNT<>1) GOTO INVALIDTYPEOBJ 

		SELECT @objname = @tmp_objname 
		
		
		
		SELECT @iconid=H.IconID 
			FROM dbo.ViewHierarchy H (NOLOCK)
			WHERE H.ObjID = @objid 
			AND H.Status & 0x08000000 <> 0x08000000
		GOTO FOUND
	END
	ELSE
	BEGIN
NOTOBJID:
		SELECT @objid = O.ObjID, @iconid=T.IconID, @srvobjid=O.RootSrvObjID
			FROM dbo.ObjectType T (NOLOCK), dbo.Object O (NOLOCK)
			WHERE O.Name=@objname AND T.Name=@typename AND O.TypeID=T.TypeID AND O.RootMachineObjID=@machineobjid AND O.Status&0x08000000=0
		IF (@@ROWCOUNT<>1) 
		BEGIN
INVALIDTYPEOBJ:
		IF (@typename IN (SELECT TypeName From dbo.fnListAllMachineType(0) ))
		BEGIN
				SELECT @objid = O.ObjID, @iconid=T.IconID, @srvobjid=O.RootSrvObjID
					FROM dbo.ObjectType T (NOLOCK), dbo.Object O (NOLOCK)
					WHERE O.Name=@objname 
					AND O.TypeID IN (SELECT TypeID from dbo.fnListAllMachineType(0) )
					AND T.TypeID IN (SELECT TypeID from dbo.fnListAllMachineType(0) )
					AND O.Status&0x08000000=0
					AND O.TypeID = T.TypeID
					ORDER BY O.RootSrvObjID

				IF (@@ROWCOUNT<>1)
					GOTO UNKNOWN 
				ELSE 
				BEGIN
					
					
					
					SELECT @iconid=H.IconID 
						FROM dbo.ViewHierarchy H (NOLOCK)
						WHERE H.ObjID = @objid 
						AND H.Status & 0x08000000 <> 0x08000000
					GOTO FOUND
				END
			END
			ELSE 
			BEGIN
UNKNOWN:
				SELECT @objid=@machineobjid, @srvobjid=@machineobjid, @objname=NULL, @typeobjname='(unknown)', @iconid=13
			END
		END
		ELSE
		BEGIN
FOUND:
			SELECT @typeobjname=(@typename + @pathdelim + @objname)
		END 
	END
END


IF (@jobid IS NULL) 
	SELECT @parenteventid=EventID, @p_severity=Severity, @p_eventmsg=EventMsg,	
		 
		@p_objid=ObjID, @p_srvobjid=RootSrvObjID, @p_status=Status  
		FROM dbo.Event WITH (index=Event_ParentEventID_idx)
		WHERE JobID IS NULL AND MachineObjID = @machineobjid AND
		ParentEventID IS NULL AND (Status&0x80000000 =0)
ELSE IF (@jobid < 0) 
	SELECT @parenteventid=EventID, @p_severity=Severity, @p_eventmsg=EventMsg, 
		@p_objid=ObjID, @p_srvobjid=RootSrvObjID, @p_status=Status
		FROM dbo.Event WITH (index=Event_ParentEventID_idx)
		WHERE JobID IS NULL AND MachineObjID = @machineobjid AND RootSrvObjID = @dropkpobjid AND KPName = @kpname AND
		ParentEventID IS NULL AND (Status&0x80000000 =0)
ELSE 
	SELECT @parenteventid=EventID, @p_severity=Severity, @p_eventmsg=EventMsg,
		 
		@p_objid=ObjID,	@p_srvobjid=RootSrvObjID, @p_status=Status
		FROM dbo.Event WITH (index=Event_ParentEventID_idx)
		WHERE JobID = @jobid AND MachineObjID = @machineobjid AND 

		ObjID = @objid AND
		ParentEventID IS NULL AND (Status&0x80000000 =0) 

SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
IF (@jobid < 0)
	SET @jobid = NULL
IF (@myerror <> 0)
BEGIN 
	ROLLBACK TRANSACTION CreateEvent
	COMMIT TRANSACTION CreateEvent
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateEvent: select from Event failed', 18, -1)
	RETURN -1
END
IF (@myrowcount = 0)
BEGIN
	
	INSERT dbo.Event (ParentEventID, JobID,  MachineObjID, Status, IconID,
		 LastOccurTime,ObjID, RootSrvObjID, MachineName, KPName,
		Severity,EventMsg,Occurrence,ModificationTime,ChildComment,Value, ElementID)
		VALUES(NULL, @jobid,  @machineobjid, @evtstatus, @p_iconid, 
		 @occurtime, @objid, @srvobjid,  @machinename, @kpname, 
		@severity,@eventmsg, 1,@mt,0,@value, @ElementID) 
	IF (@@ERROR <> 0)	
	BEGIN
		ROLLBACK TRANSACTION CreateEvent
		COMMIT TRANSACTION CreateEvent
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateEvent: failed to create a parent event on machine %s', 18, -1, @machinename)	
		RETURN -1 
	END

	SELECT @parenteventid = @@IDENTITY

	INSERT dbo.EventDetail (EventID,DropKPObjID,FirstOccurTime,TypeObjName,UserStatusID,AJobID)
		Values (@parenteventid,@dropkpobjid,@occurtime,@typeobjname,@userstatusid,@ajobid)
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION CreateEvent
		COMMIT TRANSACTION CreateEvent
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateEvent: failed to create a parent eventdetail on machine %s', 18, -1, @machinename) 
		RETURN -1
	END

	
	INSERT dbo.Event (ParentEventID, JobID, MachineObjID, Status, IconID,
		 LastOccurTime, ObjID, RootSrvObjID,  MachineName, KPName, 
		Severity, EventMsg,  Occurrence,  ModificationTime,ChildComment,Value,DepJobID, ElementID)
		VALUES(@parenteventid, @jobid,  @machineobjid, @evtstatus, @iconid, 
		 @occurtime, @objid, @srvobjid,  @machinename, @kpname, 
		@severity, @eventmsg,  1, @mt,0,@value, @depjobid, @ElementID) 
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION CreateEvent 
		COMMIT TRANSACTION CreateEvent 
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateEvent: failed to create a child event on machine %s', 18, -1, @machinename) 
		RETURN -1
	END

	SELECT @eventid = @@IDENTITY

	IF (@SCFlag<>0)
	Begin
		IF EXISTS(SELECT * FROM dbo.EventTransition Where JobID=@jobid And EventMsg = @eventmsg )
			Update dbo.EventTransition Set EventID = @eventid
			Where JobID=@jobid AND EventMsg = @eventmsg 
		ELSE
			INSERT dbo.EventTransition (EventID, JobID, EventMsg)
			VALUES(@eventid, @jobid, @eventmsg )
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION CreateEvent 
			COMMIT TRANSACTION CreateEvent 
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateEvent: failed to add EventTransition infp for %d. %s', 18, -1, @eventid, @machinename) 
			RETURN -1
		END
	End


	IF (@evt_aud = 1) 
	BEGIN
		EXEC @rc = dbo.CreateEventHistory @eventid, 'EVENT_OPEN', @evtstatus, @machinename
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			ROLLBACK TRANSACTION CreateEvent 
			COMMIT TRANSACTION CreateEvent 
			EXEC master..nqp_sp_error @pidx
			RAISERROR('CreateEvent: CreateEventHistory failed, eventid %d',18,-1,@eventid)
			RETURN -1
		END
	END

	IF (@agtmsg_len>255)
		INSERT dbo.EventDetail (EventID,DropKPObjID,FirstOccurTime,TypeObjName,UserStatusID,AgentMsglong,AJobID,ActionIdxString) 
			Values (@eventid,@dropkpobjid,@occurtime,@typeobjname,@userstatusid,@agtmsg,@ajobid,@actidx)
	ELSE
		INSERT dbo.EventDetail (EventID,DropKPObjID,FirstOccurTime,TypeObjName,UserStatusID,AgentMsgshort,AJobID,ActionIdxString) 
			Values (@eventid,@dropkpobjid,@occurtime,@typeobjname,@userstatusid,CONVERT(VARCHAR(255),@agtmsg),@ajobid,@actidx)
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION CreateEvent
		COMMIT TRANSACTION CreateEvent
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateEvent: failed to create a child eventdetail on machine %s', 18, -1, @machinename) 
		RETURN -1 
	END

	
	EXEC @rc = dbo.CreateEventDetailAction @eventid, @jobid, @actionmsg, @aidx_cnt, @actidx
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION CreateEvent
		COMMIT TRANSACTION CreateEvent
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateEvent: failed to create  eventdetailaction, eventid %d, machine %s', 18, -1, @eventid, @machinename)
		RETURN -1 
	END

END 
ELSE 
BEGIN
	SELECT @p_actionmsg= NULL , @p_typeobjname=TypeObjName
		FROM dbo.EventDetail (NOLOCK)
		WHERE EventID=@parenteventid

	IF (@enableEC=0) GOTO NOSUPPR

	DECLARE @eventsupprtime int
	SELECT @eventsupprtime=val FROM dbo.GlobalPref (NOLOCK) WHERE id=1
	IF (@eventsupprtime=0) GOTO NOSUPPR

	
	DECLARE @ec_eventid int, @ec_lastoccurtime int, @ec_occurrence int
	IF (@typeobjname IS NULL)
	BEGIN 
		IF (@eventmsg IS NULL) 
		BEGIN 
			SELECT @ec_eventid=E.EventID,@ec_lastoccurtime=LastOccurTime,@ec_occurrence=Occurrence
				FROM dbo.Event E WITH (index=Event_ParentEventID_idx),dbo.EventDetail D WITH (index=1)
				WHERE ParentEventID=@parenteventid AND Severity=@severity AND TypeObjName IS NULL AND  
				EventMsg IS NULL AND (Status&0x80000002 =0) AND
				E.EventID=D.EventID AND 
				LastOccurTime=
				(SELECT MAX(LastOccurTime) FROM dbo.Event E1 WITH (index=Event_ParentEventID_idx),dbo.EventDetail D1 WITH (index=1) 
				WHERE ParentEventID=@parenteventid AND Severity=@severity AND TypeObjName IS NULL AND
				EventMsg IS NULL AND (Status&0x80000002 =0 AND E1.EventID=D1.EventID)) 
		END
		ELSE
		BEGIN
			SELECT @ec_eventid=E.EventID,@ec_lastoccurtime=LastOccurTime,@ec_occurrence=Occurrence
				FROM dbo.Event E WITH (index=Event_ParentEventID_idx),dbo.EventDetail D WITH (index=1)
				WHERE ParentEventID=@parenteventid AND Severity=@severity AND TypeObjName IS NULL AND
				EventMsg=@eventmsg AND (Status&0x80000002 =0) AND
				E.EventID=D.EventID AND
				LastOccurTime= 
				(SELECT MAX(LastOccurTime) FROM dbo.Event E1 WITH (index=Event_ParentEventID_idx),dbo.EventDetail D1 WITH (index=1)
				WHERE ParentEventID=@parenteventid AND Severity=@severity AND TypeObjName IS NULL AND
				EventMsg=@eventmsg AND (Status&0x80000002 =0 AND E1.EventID=D1.EventID))
		END
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION CreateEvent 
			COMMIT TRANSACTION CreateEvent 
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateEvent: failed to select from Event, EventDetail', 18, -1) 
			RETURN -1
		END
	END
	ELSE
	BEGIN 
		IF (@eventmsg IS NULL)
		BEGIN
			SELECT @ec_eventid=E.EventID,@ec_lastoccurtime=LastOccurTime,@ec_occurrence=Occurrence 
				FROM dbo.Event E WITH (index=Event_ParentEventID_idx),dbo.EventDetail D WITH (index=1)
				WHERE ParentEventID=@parenteventid AND Severity=@severity AND TypeObjName=@typeobjname AND
				EventMsg IS NULL AND (Status&0x80000002 =0) AND
				E.EventID=D.EventID AND 
				LastOccurTime=
				(SELECT MAX(LastOccurTime) FROM dbo.Event E1 WITH (index=Event_ParentEventID_idx),dbo.EventDetail D1 WITH (index=1)
				WHERE ParentEventID=@parenteventid AND Severity=@severity AND TypeObjName=@typeobjname AND
				EventMsg IS NULL AND (Status&0x80000002 =0 AND E1.EventID=D1.EventID))
		END
		ELSE
		BEGIN
			SELECT @ec_eventid=E.EventID,@ec_lastoccurtime=LastOccurTime,@ec_occurrence=Occurrence
				FROM dbo.Event E WITH (index=Event_ParentEventID_idx),dbo.EventDetail D WITH (index=1) 
				WHERE ParentEventID=@parenteventid AND Severity=@severity AND TypeObjName=@typeobjname AND
				EventMsg=@eventmsg AND (Status&0x80000002 =0) AND 
				E.EventID=D.EventID AND
				LastOccurTime= 
				(SELECT MAX(LastOccurTime) FROM dbo.Event E1 WITH (index=Event_ParentEventID_idx),dbo.EventDetail D1 WITH (index=1) 
				WHERE ParentEventID=@parenteventid AND Severity=@severity AND TypeObjName=@typeobjname AND
				EventMsg=@eventmsg AND (Status&0x80000002 =0 AND E1.EventID=D1.EventID))
		END
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION CreateEvent 
			COMMIT TRANSACTION CreateEvent 
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateEvent: failed to select from Event, EventDetail', 18, -1) 
			RETURN -1
		END
	END


	IF ((@ec_eventid IS NOT NULL) AND (@eventsupprtime>(@occurtime - @ec_lastoccurtime)))
	BEGIN  
		SELECT @eventid=@ec_eventid, @occurrence=@ec_occurrence+1
		
		SELECT @oldstatus = @evtstatus, @oldseverity = @severity	 
		UPDATE dbo.Event
			SET Occurrence=Occurrence+1,
			LastOccurTime=CASE WHEN LastOccurTime>@occurtime THEN LastOccurTime ELSE @occurtime END,
			Status= Status&(0xFFFFFF00|@evtstatus) ,
			ModificationTime=@mt,
			EventMsg=@eventmsg	
				
			WHERE EventID=@ec_eventid
		IF (@@ERROR <> 0)	
		BEGIN
			ROLLBACK TRANSACTION CreateEvent
			COMMIT TRANSACTION CreateEvent 
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateEvent: failed to update a child event on machine %s', 18, -1, @machinename) 
			RETURN -1
		END

		
		IF (@evt_aud = 1) 
		BEGIN
			SELECT @operation = CASE @evtstatus WHEN 0 THEN 'EVENT_OPEN' WHEN 1 THEN 'EVENT_ACKED' ELSE 'EVENT_CLOSED' END
			EXEC @rc = dbo.CreateEventHistory @ec_eventid, @operation, @evtstatus, @machinename
			IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
			BEGIN
				ROLLBACK TRANSACTION CreateEvent 
				COMMIT TRANSACTION CreateEvent 
				EXEC master..nqp_sp_error @pidx
				RAISERROR('CreateEvent: CreateEventHistory failed, eventid %d',18,-1,@ec_eventid)
				RETURN -1
			END
		END

		IF (@agtmsg_len>255)
			UPDATE dbo.EventDetail
			SET	AgentMsglong=@agtmsg,
			FirstOccurTime=CASE WHEN FirstOccurTime<@occurtime THEN FirstOccurTime ELSE @occurtime END
			WHERE EventID=@ec_eventid 
		ELSE
			UPDATE dbo.EventDetail
			SET	AgentMsgshort=CONVERT(VARCHAR(255),@agtmsg),
			FirstOccurTime=CASE WHEN FirstOccurTime<@occurtime THEN FirstOccurTime ELSE @occurtime END
			WHERE EventID=@ec_eventid
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION CreateEvent
			COMMIT TRANSACTION CreateEvent
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateEvent: failed to update a child eventdetail on machine %s', 18, -1, @machinename) 
			RETURN -1
		END

	END
	ELSE
	BEGIN 
NOSUPPR:

		INSERT dbo.Event (ParentEventID, JobID,  MachineObjID, Status, IconID, 
			 LastOccurTime,  ObjID, RootSrvObjID, 
			MachineName, KPName,  Severity, EventMsg,  Occurrence,
			 ModificationTime,ChildComment,Value, DepJobID, ElementID)
			VALUES(@parenteventid, @jobid,  @machineobjid,@evtstatus, @iconid,	
			 @occurtime,  @objid, @srvobjid, 
			@machinename, @kpname,  @severity, @eventmsg,  1, 
			 @mt,0,@value, @depjobid, @ElementID)
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION CreateEvent
			COMMIT TRANSACTION CreateEvent
			exec master..nqp_sp_error @pidx 
			RAISERROR('CreateEvent: failed to create a child event on machine %s', 18, -1, @machinename)	 
			RETURN -1 
		END
		
		SELECT @eventid = @@IDENTITY


	IF (@SCFlag<>0)
	Begin
		INSERT dbo.EventTransition (EventID, JobID, EventMsg)
			VALUES(@eventid, @jobid, @eventmsg )
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION CreateEvent 
			COMMIT TRANSACTION CreateEvent 
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateEvent: failed to add EventTransition infp for %d. %s', 18, -1, @eventid, @machinename) 
			RETURN -1
		END
	End

		
		IF (@evt_aud = 1) 
		BEGIN
			EXEC @rc = dbo.CreateEventHistory @eventid, 'EVENT_OPEN', @evtstatus, @machinename
			IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
			BEGIN
				ROLLBACK TRANSACTION CreateEvent 
				COMMIT TRANSACTION CreateEvent 
				EXEC master..nqp_sp_error @pidx
				RAISERROR('CreateEvent: CreateEventHistory failed, eventid %d',18,-1,@eventid)
				RETURN -1
			END
		END

		IF (@agtmsg_len>255)
			INSERT dbo.EventDetail(EventID,DropKPObjID,FirstOccurTime,UserStatusID,TypeObjName,AgentMsglong,AJobID,ActionIdxString)
				VALUES(@eventid,@dropkpobjid,@occurtime,@userstatusid,@typeobjname,@agtmsg,@ajobid,@actidx)
		ELSE
			INSERT dbo.EventDetail(EventID,DropKPObjID,FirstOccurTime,UserStatusID,TypeObjName,AgentMsgshort,AJobID,ActionIdxString)
				VALUES(@eventid,@dropkpobjid,@occurtime,@userstatusid,@typeobjname,CONVERT(VARCHAR(255),@agtmsg),@ajobid,@actidx)
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION CreateEvent
			COMMIT TRANSACTION CreateEvent 
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateEvent: failed to create a child eventdetail on machine %s', 18, -1, @machinename)		
			RETURN -1 
		END

		
		EXEC @rc = dbo.CreateEventDetailAction @eventid, @jobid, @actionmsg, @aidx_cnt, @actidx
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			ROLLBACK TRANSACTION CreateEvent
			COMMIT TRANSACTION CreateEvent
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateEvent: failed to create  eventdetailaction, eventid %d, machine %s', 18, -1, @eventid, @machinename)
			RETURN -1 
		END

	END
	
	
	IF (@p_status = 2 OR @severity <= @p_severity)
		SELECT @p_severity=@severity, @p_eventmsg=@eventmsg, @p_actionmsg=@actionmsg, @p_typeobjname=@typeobjname, @p_objid=@objid 	

	UPDATE dbo.Event
		SET	Status = Status&(0xFFFFFF00|@evtstatus) ,
		LastOccurTime = CASE WHEN @occurtime > LastOccurTime THEN @occurtime ELSE LastOccurTime END,
		Severity = @p_severity,
		EventMsg = @p_eventmsg, 
		
		
		ObjID = @p_objid,
		RootSrvObjID = @p_srvobjid,
		Occurrence = Occurrence+1,  
		ModificationTime = @mt,
		ElementID = @ElementID 
		WHERE EventID = @parenteventid
	IF (@@ERROR <> 0)
	BEGIN 
		ROLLBACK TRANSACTION CreateEvent
		COMMIT TRANSACTION CreateEvent
		exec master..nqp_sp_error @pidx 
		RAISERROR('CreateEvent: failed to update a parent event on machine %s', 18, -1, @machinename)		 
		RETURN -1 
	END

	UPDATE dbo.EventDetail
		SET	FirstOccurTime = CASE WHEN @occurtime < FirstOccurTime THEN @occurtime ELSE FirstOccurTime END,
		
		TypeObjName = @p_typeobjname
		WHERE EventID=@parenteventid
	IF (@@ERROR <> 0) 
	BEGIN 
		ROLLBACK TRANSACTION CreateEvent  
		COMMIT TRANSACTION CreateEvent 
		exec master..nqp_sp_error @pidx 
		RAISERROR('CreateEvent: failed to update a parent eventdetail on machine %s', 18, -1, @machinename)	 
		RETURN -1 	
	END
END
 

IF (@objid IS NOT NULL) AND (@evtstatus = 0)
BEGIN 
	EXEC @rc = dbo.UpdateEventCountEx @objid, @severity, 1
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN 
		IF (@nq_debug = 1)
		BEGIN
			EXEC dbo.verifyEvent @eventid, 'CreateEvent calls UpdateEventStatusEx and errout'
		END
		ROLLBACK TRANSACTION CreateEvent  
		COMMIT TRANSACTION CreateEvent 
		exec master..nqp_sp_error @pidx 
		RAISERROR('CreateEvent: failed to UpdateEventCountEx', 18, -1)
		RETURN -1 	
	END
END
IF (@nq_debug = 1)
BEGIN
	EXEC dbo.verifyEvent @eventid, 'CreateEvent calls UpdateEventStatusEx and no error'
	if (@@trancount = 0) 
	BEGIN
		exec master..nqp_sp_error @pidx 
		RETURN -1
	END
END

IF (@progautoacksev > 0) 
BEGIN
	IF (@severity > @progautoacksev)
	BEGIN
		EXEC @rc = dbo.UpdateEventStatusEx @eventid, 2, @evtstatus, @actualstatus out, 0
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			IF (@nq_debug = 1)
				EXEC dbo.verifyEvent @eventid, 'CreateEvent calls UpdateEventStatusEx and err out'

			ROLLBACK TRANSACTION CreateEvent  
			COMMIT TRANSACTION CreateEvent 
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateEvent: failed to auto-ack, eventid %d',18,-1,@eventid)
			RETURN -1
		END
	END
END
IF (@nq_debug = 1)
BEGIN
	EXEC dbo.verifyEvent @eventid, 'CreateEvent calls UpdateEventStatusEx before Commit'
	if (@@trancount = 0) 
	BEGIN
		exec master..nqp_sp_error @pidx 
		RETURN -1
	END
END

COMMIT TRANSACTION CreateEvent 
exec master..nqp_sp_done @pidx, @stime 
RETURN 0


GO


