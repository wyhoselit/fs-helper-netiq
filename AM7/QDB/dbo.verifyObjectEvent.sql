IF OBJECT_ID ( 'dbo.verifyObjectEvent', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[verifyObjectEvent]
GO


CREATE PROCEDURE [dbo].[verifyObjectEvent]
	@objid int,
	@caller varchar(255)
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @mt int
exec master..nq_time @mt out
DECLARE @stime int, @pidx int

DECLARE @parenteventid int
DECLARE @jobid int
DECLARE @machineobjid int
DECLARE @now int
DECLARE @occurrence int
DECLARE @msg varchar(255)
DECLARE @agtmsg varchar(2000)
DECLARE @rc int 
exec master..nqp_sp_try 'verifyObjectEvent', @pidx output, @stime output

if NOT EXISTS (SELECT 1 from dbo.Object where ObjID = @objid AND Status&0x08000000 = 0 )
BEGIN
	
	exec master..nqp_sp_error @pidx
	return 0 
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
		AND ObjID = @objid
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('verifyObjectEvent/%s: error in "SELECT  @C1EventCount = SUM(CASE WHEN Severity BETWEEN @c1min AND @c1max THEN Occurrence ELSE 0 END)..." for objid %d',18,-1,@caller, @objid)
		exec master..nqp_sp_error @pidx
		RETURN -1
	END

	SELECT  @oC1EventCount = C1EventCount,
		@oC2EventCount = C2EventCount,
		@oC3EventCount = C3EventCount,
		@oC4EventCount = C4EventCount
		FROM dbo.Object
		WHERE ObjID = @objid
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('verifyObjectEvent/%s: error in "SELECT  @oC1EventCount = C1EventCount..." for objid %d',
			18,-1,@caller, @objid)
		exec master..nqp_sp_error @pidx
		RETURN -1
	END

	IF (@oC1EventCount <> @C1EventCount) 
	BEGIN
		
		
		UPDATE dbo.GlobalPref
			SET val = 0
			WHERE id = 9999 

		

		
		RAISERROR('verifyObjectEvent/%s: @oC1EventCount (%d) <> @C1EventCount (%d) for objid %d.',
			18,-1,@caller, @oC1EventCount, @C1EventCount, @objid)
		SET ROWCOUNT 1    
		SELECT @jobid = JobID, @machineobjid = MachineObjID From dbo.Event where ObjID = @objid
		SET ROWCOUNT 0
		SELECT @msg    = 'verifyObjectEvent: inconsistency occurs where ObjectEventCount <> ActualEventCount'
		SELECT @agtmsg = 'verifyObjectEvent/' + convert(varchar(255),@caller) + ': @oC1EventCount (' + convert(varchar(255),@oC1EventCount) + ') <> @C1EventCount ('
					+ Convert(varchar(255),@C1EventCount) + ') for objectid '+ Convert(varchar(255),@objid) 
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

		

		
		RAISERROR('verifyObjectEvent/%s: @oC2EventCount (%d) <> @C2EventCount (%d) for objid %d.',
			18,-1,@caller, @oC2EventCount, @C2EventCount, @objid)
		SET ROWCOUNT 1    
		SELECT @jobid = JobID, @machineobjid = MachineObjID From dbo.Event where ObjID = @objid
		SET ROWCOUNT 0
		SELECT @msg    = 'verifyObjectEvent: inconsistency occurs where ObjectEventCount <> ActualEventCount'
		SELECT @agtmsg = 'verifyObjectEvent/' + convert(varchar(255),@caller) + ': @oC2EventCount (' + convert(varchar(255),@oC2EventCount) + ') <> @C2EventCount ('
					+ Convert(varchar(255),@C2EventCount) + ') for objectid '+ Convert(varchar(255),@objid) 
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

		

		
		RAISERROR('verifyObjectEvent/%s: @oC3EventCount (%d) <> @C3EventCount (%d) for objid %d.',
			18,-1,@caller, @oC3EventCount, @C3EventCount, @objid)
		SET ROWCOUNT 1    
		SELECT @jobid = JobID, @machineobjid = MachineObjID From dbo.Event where ObjID = @objid
		SET ROWCOUNT 0
		SELECT @msg    = 'verifyObjectEvent: inconsistency occurs where ObjectEventCount <> ActualEventCount'
		SELECT @agtmsg = 'verifyObjectEvent/' + convert(varchar(255),@caller) + ': @oC3EventCount (' + convert(varchar(255),@oC3EventCount) + ') <> @C3EventCount ('
					+ Convert(varchar(255),@C3EventCount) + ') for objectid '+ Convert(varchar(255),@objid) 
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

		

		
		RAISERROR('verifyObjectEvent/%s: @oC4EventCount (%d) <> @C4EventCount (%d) for objid %d.',
			18,-1,@caller, @oC4EventCount, @C4EventCount, @objid)
		SELECT @msg    = 'verifyObjectEvent: inconsistency occurs where ObjectEventCount <> ActualEventCount'
		SELECT @agtmsg = 'verifyObjectEvent/' + convert(varchar(255),@caller) + ': @oC4EventCount (' + convert(varchar(255),@oC4EventCount) + ') <> @C4EventCount ('
					+ Convert(varchar(255),@C4EventCount) + ') for objectid '+ Convert(varchar(255),@objid) 
		EXEC master..nq_now @now output
		SET ROWCOUNT 1    
		SELECT @jobid = JobID, @machineobjid = MachineObjID From dbo.Event where ObjID = @objid
		SET ROWCOUNT 0
		EXEC dbo.CreateEvent @rc output, @parenteventid output, @jobid, @machineobjid,
			@now, NULL, NULL, NULL, NULL, 5, @msg, NULL, @occurrence output, @agtmsg, 
			1, NULL            
		exec master..nqp_sp_error @pidx
		return -8
	END 

exec master..nqp_sp_done @pidx, @stime
RETURN 0



GO


