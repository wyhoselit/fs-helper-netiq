IF OBJECT_ID ( 'dbo.verifyEvent', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[verifyEvent]
GO














CREATE PROCEDURE [dbo].[verifyEvent]
	@eventid int,
	@caller varchar(255)
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @mt int
exec master..nq_time @mt out
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'verifyEvent', @pidx output, @stime output

if NOT EXISTS (SELECT 1 from Event where EventID = @eventid AND Status&0x08000000 = 0 )
BEGIN
	
	exec master..nqp_sp_done @pidx, @stime
	return 0 
END



	   



DECLARE @pevent int
DECLARE @childcount int
DECLARE @childEventCount int
DECLARE @parentEventCount int

DECLARE @parenteventid int
DECLARE @jobid int
DECLARE @machineobjid int
DECLARE @now int
DECLARE @occurrence int
DECLARE @msg varchar(255)
DECLARE @agtmsg varchar(2000)
DECLARE @rc int 

SELECT @pevent = ParentEventID FROM dbo.Event where EventID = @eventid
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('verifyEvent/%s: error in finding parent event for event %d',18,-1,@caller, @eventid)
	exec master..nqp_sp_error @pidx
	return -1 
END

IF @pevent IS NOT NULL  
BEGIN 
	
	IF NOT EXISTS (SELECT 1 FROM dbo.Event WHERE EventID = @pevent)
	BEGIN
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('verifyEvent/%s: error in "IF NOT EXISTS (SELECT 1 FROM dbo.Event WHERE EventID = @pevent)" for eventid %d',18,-1,@caller, @eventid)
			exec master..nqp_sp_error @pidx
			return -1
		END
		RAISERROR('verifyEvent/%s: missing parent for eventid %d',18,-1,@caller, @eventid)
		
		exec master..nqp_sp_error @pidx
		return -2
	END
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('verifyEvent/%s: error in "IF NOT EXISTS (SELECT 1 FROM dbo.Event WHERE EventID = @pevent)" for eventid %d',18,-1,@caller, @eventid)
		exec master..nqp_sp_error @pidx
		return -1
	END

	
	SELECT @parentEventCount = Occurrence FROM dbo.Event WHERE EventID = @pevent
	SELECT @childEventCount = SUM(Occurrence) FROM dbo.Event where ParentEventID = @pevent AND Status&0xFF < 3 AND Status&0x80000000 = 0  
END
ELSE 
BEGIN
	SELECT @pevent = @eventid
	
	SELECT @childcount = COUNT(*) FROM dbo.Event WHERE ParentEventID = @eventid
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('verifyEvent/%s: error in "SELECT @childcount = COUNT(*) FROM dbo.Event WHERE ParentEventID = @eventid" for eventid %d',18,-1,@caller, @eventid)
		exec master..nqp_sp_error @pidx
		return -1
	END
	IF @childcount = 0
	BEGIN
		
		RAISERROR('verifyEvent/%s: missing children for event %d',18,-1,@caller, @eventid)
		exec master..nqp_sp_error @pidx
		RETURN -3
	END
	
	SELECT @parentEventCount = Occurrence FROM dbo.Event WHERE EventID = @eventid
	SELECT @childEventCount = SUM(Occurrence) FROM dbo.Event where ParentEventID = @eventid AND Status&0xFF < 3 AND Status&0x80000000 = 0  
END

IF (@parentEventCount <> @childEventCount) 
BEGIN

	
	
	
	UPDATE dbo.GlobalPref
		SET val = 0
		WHERE id = 9999 
	RAISERROR('verifyEvent/%s: @parentEventCount (%d) <> @childEventCount (%d) for eventid %d;',
		18,-1,@caller, @parentEventCount, @childEventCount, @eventid)
	SELECT @msg    = 'verifyEvent: inconsistency occurs where parentEventCount <> childEventCount'
	SELECT @agtmsg = 'verifyEvent/' + convert(varchar(255),@caller) + ': @parentEventCount (' + Convert(varchar(255),@parentEventCount) + ') <> @childEventCount ('
				+ Convert(varchar(255),@childEventCount) + ') for eventid '+ Convert(varchar(255),@eventid)
	EXEC master..nq_now @now output
	EXEC dbo.CreateEvent @rc output, @parenteventid output, @jobid, @machineobjid,
		@now, NULL, NULL, NULL, NULL, 5, @msg, NULL, @occurrence output, @agtmsg, 
		1, NULL
	exec master..nqp_sp_error @pidx
	return -5
END 

DECLARE @targetObj int
SELECT @targetObj = ObjID FROM dbo.Event WHERE EventID = @eventid
IF (@targetObj IS NULL OR @targetObj <= 0 OR @@ERROR <> 0)
BEGIN
	
	RAISERROR('verifyEvent/%s: error in "SELECT @targetObj = ObjID FROM dbo.Event WHERE EventID = @eventid" for eventid %d',18,-1,@caller, @eventid)
	exec master..nqp_sp_error @pidx
	RETURN -4
END


DECLARE @c1min int, @c1max int, @c2min int, @c2max int, @c3min int, @c3max int, @c4min int, @c4max int
DECLARE @C1EventCount int,  @C2EventCount int,  @C3EventCount int,  @C4EventCount int
DECLARE @oC1EventCount int, @oC2EventCount int, @oC3EventCount int, @oC4EventCount int


	EXEC dbo.GetGlobalSeverity @c1min out,@c1max out, @c2min out, @c2max out,
		@c3min out,@c3max out, @c4min out, @c4max out
	SELECT  @C1EventCount = SUM(CASE WHEN Severity BETWEEN @c1min AND @c1max THEN Occurrence ELSE 0 END),
		@C2EventCount = SUM(CASE WHEN Severity BETWEEN @c2min AND @c2max THEN Occurrence ELSE 0 END),
		@C3EventCount = SUM(CASE WHEN Severity BETWEEN @c3min AND @c3max THEN Occurrence ELSE 0 END),
		@C4EventCount = SUM(CASE WHEN Severity BETWEEN @c4min AND @c4max THEN Occurrence ELSE 0 END)
		FROM dbo.Event
		WHERE Status&0x80000000 = 0  
		AND Status&0xF = 0  
		AND ParentEventID IS NOT NULL
		AND ObjID = @targetObj
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('verifyEvent/%s: error in "SELECT  @C1EventCount = SUM(CASE WHEN Severity BETWEEN @c1min AND @c1max THEN Occurrence ELSE 0 END)..." for eventid %d',18,-1,@caller, @eventid)
		exec master..nqp_sp_error @pidx
		RETURN -1
	END

	SELECT  @oC1EventCount = C1EventCount,
		@oC2EventCount = C2EventCount,
		@oC3EventCount = C3EventCount,
		@oC4EventCount = C4EventCount
		FROM dbo.Object
		WHERE ObjID = @targetObj
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('verifyEvent/%s: error in "SELECT  @oC1EventCount = C1EventCount..." for eventid %d objid %d',18,-1,@caller, @eventid, @targetObj)
		exec master..nqp_sp_error @pidx
		RETURN -1
	END

	IF (@oC1EventCount <> @C1EventCount) 
	BEGIN
		
		
		UPDATE dbo.GlobalPref
			SET val = 0
			WHERE id = 9999 

		

		
		RAISERROR('verifyEvent/%s: @oC1EventCount (%d) <> @C1EventCount (%d) for eventid %d objid %d;',
			18,-1,@caller, @oC1EventCount, @C1EventCount, @eventid, @targetObj)
		SELECT @jobid = JobID, @machineobjid = MachineObjID From dbo.Event where EventID = @eventid
		SELECT @msg    = 'verifyEvent: inconsistency occurs where ObjectEventCount <> ActualEventCount'
		SELECT @agtmsg = 'verifyEvent' + convert(varchar(255),@caller) + ': @oC1EventCount (' + convert(varchar(255),@oC1EventCount) + ') <> @C1EventCount ('
					+ Convert(varchar(255),@C1EventCount) + ') for eventid '+ Convert(varchar(255),@eventid) + ' objid '
					+ Convert(varchar(255),@targetObj)
		EXEC master..nq_now @now output
		EXEC dbo.CreateEvent @rc output, @parenteventid output, @jobid, @machineobjid,
			@now, NULL, NULL, NULL, NULL, 5, @msg, NULL, @occurrence output, @agtmsg, 
			1, NULL

		exec master..nqp_sp_error @pidx
		return -5
	END 
	IF (@oC2EventCount <> @C2EventCount) 
	BEGIN
		
		
		UPDATE dbo.GlobalPref
			SET val = 0
			WHERE id = 9999 

		

		
		RAISERROR('verifyEvent/%s: @oC2EventCount (%d) <> @C2EventCount (%d) for eventid %d objid %d;',
			18,-1,@caller, @oC2EventCount, @C2EventCount, @eventid, @targetObj)
		SELECT @jobid = JobID, @machineobjid = MachineObjID From dbo.Event where EventID = @eventid
		SELECT @msg    = 'verifyEvent: inconsistency occurs where ObjectEventCount <> ActualEventCount'
		SELECT @agtmsg = 'verifyEvent' + convert(varchar(255),@caller) + ': @oC2EventCount (' + convert(varchar(255),@oC2EventCount) + ') <> @C2EventCount ('
					+ Convert(varchar(255),@C2EventCount) + ') for eventid '+ Convert(varchar(255),@eventid) + ' objid '
					+ Convert(varchar(255),@targetObj)
		EXEC master..nq_now @now output
		EXEC dbo.CreateEvent @rc output, @parenteventid output, @jobid, @machineobjid,
			@now, NULL, NULL, NULL, NULL, 5, @msg, NULL, @occurrence output, @agtmsg, 
			1, NULL
		exec master..nqp_sp_error @pidx
		return -6
	END 
	IF (@oC3EventCount <> @C3EventCount) 
	BEGIN
		
		
		UPDATE dbo.GlobalPref
			SET val = 0
			WHERE id = 9999 

		

		
		RAISERROR('verifyEvent/%s: @oC3EventCount (%d) <> @C3EventCount (%d) for eventid %d objid %d;',
			18,-1,@caller, @oC3EventCount, @C3EventCount, @eventid, @targetObj)
		SELECT @jobid = JobID, @machineobjid = MachineObjID From dbo.Event where EventID = @eventid
		SELECT @msg    = 'verifyEvent: inconsistency occurs where ObjectEventCount <> ActualEventCount'
		SELECT @agtmsg = 'verifyEvent' + convert(varchar(255),@caller) + ': @oC3EventCount (' + convert(varchar(255),@oC3EventCount) + ') <> @C3EventCount ('
					+ Convert(varchar(255),@C3EventCount) + ') for eventid '+ Convert(varchar(255),@eventid) + ' objid '
					+ Convert(varchar(255),@targetObj)
		EXEC master..nq_now @now output
		EXEC dbo.CreateEvent @rc output, @parenteventid output, @jobid, @machineobjid,
			@now, NULL, NULL, NULL, NULL, 5, @msg, NULL, @occurrence output, @agtmsg, 
			1, NULL
		exec master..nqp_sp_error @pidx
		return -7
	END 
	IF (@oC4EventCount <> @C4EventCount) 
	BEGIN
		
		
		UPDATE dbo.GlobalPref
			SET val = 0
			WHERE id = 9999 

		

		
		RAISERROR('verifyEvent/%s: @oC4EventCount (%d) <> @C4EventCount (%d) for eventid %d objid %d;',
			18,-1,@caller, @oC4EventCount, @C4EventCount, @eventid, @targetObj)
		SELECT @jobid = JobID, @machineobjid = MachineObjID From dbo.Event where EventID = @eventid
		SELECT @msg    = 'verifyEvent: inconsistency occurs where ObjectEventCount <> ActualEventCount'
		SELECT @agtmsg = 'verifyEvent' + convert(varchar(255),@caller) + ': @oC4EventCount (' + convert(varchar(255),@oC4EventCount) + ') <> @C4EventCount ('
					+ Convert(varchar(255),@C4EventCount) + ') for eventid ' + Convert(varchar(255),@eventid) + ' objid '
					+ Convert(varchar(255),@targetObj)
		EXEC master..nq_now @now output
		EXEC dbo.CreateEvent @rc output, @parenteventid output, @jobid, @machineobjid,
			@now, NULL, NULL, NULL, NULL, 5, @msg, NULL, @occurrence output, @agtmsg, 
			1, NULL
		exec master..nqp_sp_error @pidx
		return -8
	END 

exec master..nqp_sp_done @pidx, @stime
RETURN 0



GO


