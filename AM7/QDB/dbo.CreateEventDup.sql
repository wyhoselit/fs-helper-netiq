IF OBJECT_ID ( 'dbo.CreateEventDup', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateEventDup]
GO


CREATE PROCEDURE [dbo].[CreateEventDup]
	@eventid int output,
	@parenteventid int output,
	@origeventid int output,	
	@occurtime int,
	@severity int,
	@eventmsg varchar(255), 	
	@agtmsg text,
	@occurrence int output, 
        @evtstatus int = 0, 
	@actionmsg varchar(255) = NULL, 
	@aidx_cnt int = 0, 
	@actidx varchar(255) = NULL,
	@ElementID	nvarchar(255)  = NULL,		
	@XMLData	ntext = NULL,	

@origjobid	int=NULL,	
@origeventmsg	varchar(255)=NULL


WITH ENCRYPTION
AS





DECLARE @stime int, @pidx int, @SCFlag int
exec master..nqp_sp_try 'CreateEventDup', @pidx output, @stime output



DECLARE @status int, @objid int, @mt int, @rc int, @agentmsgshort varchar(255), @jobid int,
		@agtmsg_len int, @t_eventmsg varchar(255), @oldstatus int, @oldseverity int, 
		@progautoacksev int, @evtval int,  @now int, @actualstatus int, @evt_aud int,
		@machinename varchar(128)

EXEC dbo.GetGlobalPref 71, @progautoacksev output

EXEC dbo.GetGlobalPref 72 , @evt_aud output

DECLARE @nq_debug int
EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	RAISERROR('failed dbo.GetGlobalPref 9999.', 18, -1)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

SELECT @oldstatus = 0xFFFFFFFF, @oldseverity = 0

IF (@origeventid=0 OR  @origeventid IS NULL)
Begin	
	Select @origeventid= EventID From dbo.EventTransition Where 	    
		JobID	=  @origjobid
		And EventMsg    = @origeventmsg
	IF (@@ROWCOUNT<0)
	BEGIN
	  exec master..nqp_sp_error @pidx
	  RAISERROR('CreateEventDup: invalid child event for Job Event %d %s', 18, -1, @origeventid, @origeventmsg)
	  RETURN -1025
	END
	Set @SCFlag = 1
End
SELECT @eventid=@origeventid, @agtmsg_len = DATALENGTH(@agtmsg)
SELECT @parenteventid=ParentEventID, @machinename=MachineName, @status=Status, @jobid = JobID, 
	   @objid=ObjID, @occurrence=Occurrence, @t_eventmsg=EventMsg
  FROM dbo.Event WITH (index=1) 
  WHERE EventID=@origeventid AND Status&0x80000000=0
IF (@@ROWCOUNT<>1)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('CreateEventDup: invalid child eventid %d', 18, -1, @origeventid)
  RETURN -1025
END



Declare @depjobid int, @ret int, @masterjobid int
Set @depjobid =@jobid
Exec @ret = dbo.GetMasterJobID @jobid, @masterjobid output
IF @masterjobid is NOT NULL
	Set @jobid = @masterjobid
ELSE
	Set @depjobid = NULL




IF (@parenteventid IS NULL)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('CreateEventDup: event %d is a parent event',18,-1,@origeventid)
  RETURN -1
END

IF (@eventmsg IS NULL OR ISNULL(DATALENGTH(@eventmsg),0) = 0)
  SELECT @eventmsg = @t_eventmsg

EXEC master..nq_time @mt output

BEGIN TRANSACTION CreateEventDup
SAVE TRANSACTION CreateEventDup
 
INSERT dbo.Event(ParentEventID,JobID,MachineObjID,MachineName,Status,
             LastOccurTime,
			 ObjID,KPName,Severity,EventMsg,Occurrence,IconID,ModificationTime,ChildComment,RootSrvObjID, DepJobID, ElementID)
	SELECT ParentEventID,JobID,MachineObjID,MachineName,@evtstatus,
		CASE WHEN LastOccurTime<@occurtime THEN @occurtime ELSE LastOccurTime END,
		ObjID,KPName,@severity,@eventmsg,1,IconID,@mt,0,RootSrvObjID, @depjobid , @ElementID 
		FROM dbo.Event
		WHERE EventID=@origeventid

IF (@@ERROR<>0)
BEGIN
    ROLLBACK TRANSACTION CreateEventDup
    COMMIT TRANSACTION CreateEventDup
    exec master..nqp_sp_error @pidx
    RAISERROR('CreateEventDup: failed to dup a new child Event from eventid %d',18,-1,@origeventid)
    RETURN -1
END

SELECT @eventid = @@IDENTITY


  IF (@evt_aud = 1) 
  BEGIN
	EXEC @rc = dbo.CreateEventHistory @eventid, 'Create-dup', @evtstatus, @machinename
	IF (@rc <> 0)
	BEGIN
		ROLLBACK TRANSACTION CreateEventDup
		COMMIT TRANSACTION CreateEventDup
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateEventDup: CreateEventHistory failed, eventid %d',18,-1,@eventid)
		RETURN -1
	END
  END

IF (@agtmsg_len>255)
	INSERT dbo.EventDetail (EventID,DropKPObjID,FirstOccurTime,TypeObjName,UserStatusID,AgentMsglong,AJobID,
			ActionIdxString) 
		SELECT @eventid,DropKPObjID,
			CASE WHEN FirstOccurTime<@occurtime THEN FirstOccurTime ELSE @occurtime END,
			TypeObjName,NULL,@agtmsg,NULL,
			@actidx
		FROM dbo.EventDetail
		WHERE EventID=@origeventid
ELSE
	INSERT dbo.EventDetail (EventID,DropKPObjID,FirstOccurTime,TypeObjName,UserStatusID,AgentMsgshort,AJobID,
			ActionIdxString) 
		SELECT @eventid,DropKPObjID,
			CASE WHEN FirstOccurTime<@occurtime THEN FirstOccurTime ELSE @occurtime END,
			TypeObjName,NULL,CONVERT(VARCHAR(255),@agtmsg),NULL,
			@actidx
		FROM dbo.EventDetail
		WHERE EventID=@origeventid

IF (@@ERROR<>0)
BEGIN
    ROLLBACK TRANSACTION CreateEventDup 
    COMMIT TRANSACTION CreateEventDup 
    exec master..nqp_sp_error @pidx
    RAISERROR('CreateEventDup: failed to dup a new child EventDetail from eventid %d',18,-1,@origeventid)
    RETURN -1
END

IF (@actionmsg IS NOT NULL)
BEGIN
	EXEC @rc = dbo.CreateEventDetailAction @eventid, @jobid, @actionmsg, @aidx_cnt, @actidx
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION CreateEventDup
	COMMIT TRANSACTION CreateEventDup
	exec master..nqp_sp_error @pidx
		RAISERROR('CreateEventDup: failed to create  eventdetailaction, eventid %d, machine %s', 18, -1, @eventid, @machinename)
	RETURN -1 
END
END

IF (@evtstatus&0xFF=0)
BEGIN
  EXEC @rc = dbo.UpdateEventCountEx @objid, @severity, 1
  IF (@rc <> 0)
  BEGIN
    ROLLBACK TRANSACTION CreateEventDup
    COMMIT TRANSACTION CreateEventDup
    exec master..nqp_sp_error @pidx
    RAISERROR('CreateEventDup: failed to update eventcount of objid %d',18,-1,@objid) 
    RETURN -1
  END
END 

DECLARE @p_update int

SELECT @p_update = CASE WHEN (SELECT Severity FROM dbo.Event WHERE EventID=@parenteventid)>=@severity OR (SELECT Status&0xFF FROM dbo.Event WHERE EventID=@parenteventid)=2 THEN 1 ELSE 0 END


UPDATE dbo.Event
  SET	Occurrence = Occurrence+1,
	Status = CASE WHEN (Status & 0xFF) < @evtstatus THEN Status ELSE (Status&0x7FFFFF00|@evtstatus) END,
	Severity = CASE @p_update WHEN 1 THEN @severity ELSE Severity END,
	EventMsg = CASE @p_update WHEN 1 THEN @eventmsg ELSE EventMsg END,
	LastOccurTime = CASE WHEN LastOccurTime>@occurtime THEN LastOccurTime ELSE @occurtime END,
	ObjID = CASE @p_update WHEN 1 THEN @objid ELSE ObjID END,
	ModificationTime=@mt, ElementID = @ElementID 
  WHERE EventID=@parenteventid
IF (@@ERROR<>0)
BEGIN
  ROLLBACK TRANSACTION CreateEventDup 
  COMMIT TRANSACTION CreateEventDup 
  exec master..nqp_sp_error @pidx
  RAISERROR('CreateEventDup: failed to update parent eventid %d',18,-1,@parenteventid) 
  RETURN -1
END

IF (@p_update=1)
BEGIN
  UPDATE dbo.EventDetail
    SET	TypeObjName = (SELECT TypeObjName FROM dbo.EventDetail WHERE EventID=@eventid)
	
    WHERE EventID=@parenteventid
  IF (@@ERROR<>0)
  BEGIN
    ROLLBACK TRANSACTION CreateEventDup 
    COMMIT TRANSACTION CreateEventDup 
    exec master..nqp_sp_error @pidx
    RAISERROR('CreateEventDup: failed to update parent eventid %d',18,-1,@parenteventid)
    RETURN -1
  END
END

IF (@progautoacksev > 0 AND @evtstatus=0) 
BEGIN
  IF (@severity > @progautoacksev)
	EXEC @rc = dbo.UpdateEventStatusEx @eventid, 2, 0, @actualstatus out, 1
	IF (@rc <> 0)
	BEGIN
		IF (@nq_debug = 1)
		BEGIN
			EXEC dbo.verifyEvent @eventid, 'CreateEventDup calls UpdateEventStatusEx and error out'
		END

		ROLLBACK TRANSACTION CreateEventDup 
		COMMIT TRANSACTION CreateEventDup 
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateEventDup: failed to auto-ack, eventid %d',18,-1,@eventid)
		RETURN -1
	END
END


IF @SCFlag = 1
	Delete dbo.EventTransition Where JobID	=  @origjobid
		And EventMsg = @origeventmsg
ELSE
	Delete dbo.EventTransition Where EventID = @origeventid

IF @@ERROR <>0
Begin
	ROLLBACK TRANSACTION CreateEventDup 
	COMMIT TRANSACTION CreateEventDup 
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateEventDup: failed to delete entry from EventTransition for eventid %d',18,-1,@origeventid)
	RETURN -1
END

IF (@nq_debug = 1)
BEGIN
	EXEC dbo.verifyEvent @eventid, 'CreateEventDup calls UpdateEventStatusEx before Commit'
	if (@@trancount = 0) 
	BEGIN
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
END


COMMIT TRANSACTION CreateEventDup
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


