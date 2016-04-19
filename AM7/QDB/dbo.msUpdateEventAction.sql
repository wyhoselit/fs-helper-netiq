IF OBJECT_ID ( 'dbo.msUpdateEventAction', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[msUpdateEventAction]
GO


CREATE PROCEDURE [dbo].[msUpdateEventAction]
	@eventid int,
	@actionidx int,
	@actionmsg varchar(255), 
	@actionendtime int
WITH ENCRYPTION
AS

DECLARE @mt int

DECLARE @actionstatus int
DECLARE @stime int, @pidx int, @rc int, @val int, @ownerjobid int, 
	@flag int, @type int
exec master..nqp_sp_try 'msUpdateEventAction', @pidx output, @stime output

EXEC dbo.GetGlobalPref 29 , @val output

exec master..nq_time @mt output

IF CHARINDEX('Undefined', @actionmsg) > 0  
	SET @actionstatus = 0x00010000
ELSE IF CHARINDEX('Progress', @actionmsg) > 0
	SET @actionstatus = 0x00020000
ELSE IF CHARINDEX ('Unscheduled', @actionmsg) > 0
	SET @actionstatus = 0x00040000
ELSE 
	SET @actionstatus = 0x00080000

BEGIN TRANSACTION msUpdateEventAction
SAVE TRANSACTION msUpdateEventAction

IF NOT EXISTS (SELECT EventID FROM dbo.EventDetailAction WHERE EventID = @eventid AND ActionIdx = @actionidx)
BEGIN
	DECLARE @w_actionname VARCHAR(256)
	SELECT @w_actionname = A.ActionName
	 FROM dbo.ActionTmpl A (NOLOCK), dbo.Event B
	  WHERE B.EventID = @eventid
	  AND A.OwnerJobID = B.JobID
	  AND A.ActionIdx = @actionidx
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION msUpdateEventAction
		COMMIT TRANSACTION msUpdateEventAction
		exec master..nqp_sp_error @pidx
		RAISERROR('msUpdateEventAction: failed to get @w_actionname for event id %d, actionidx %d', 18, -1, @eventid, @actionidx)
		RETURN -1
	END 
	INSERT dbo.EventDetailAction (EventID, ActionIdx, AKPName, ActionMsg, Status, ActionStartTime, ActionEndTime)
	 VALUES (@eventid, @actionidx, @w_actionname, @actionmsg, @actionstatus, NULL, @actionendtime)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION msUpdateEventAction
		COMMIT TRANSACTION msUpdateEventAction
		exec master..nqp_sp_error @pidx
		RAISERROR('msUpdateEventAction: failed to insert new EventDetailAction for eventid %d, actionidx %d', 18, -1, @eventid, @actionidx)
		RETURN -1
	END 
END
UPDATE dbo.EventDetailAction
 SET ActionMsg=@actionmsg, ActionEndTime=@actionendtime, 
     Status = (Status&0xFF) | @actionstatus
  WHERE EventID=@eventid
   AND ActionIdx = @actionidx
IF (@@ERROR<>0 OR @@ROWCOUNT<>1)
BEGIN
  ROLLBACK TRANSACTION msUpdateEventAction
  COMMIT TRANSACTION msUpdateEventAction
  exec master..nqp_sp_error @pidx
  RAISERROR('msUpdateEventAction: invalid or failed for event id %d', 18, -1, @eventid)
  RETURN -1
END 
COMMIT TRANSACTION msUpdateEventAction

IF (@val = 1) 
BEGIN
	IF (@flag = 1)   
		SELECT @type = 4 
	ELSE
		SELECT @type = 2 

	SELECT @ownerjobid = JobID FROM dbo.Event (NOLOCK) 
		WHERE EventID = @eventid AND Status&0x80000000=0
	IF ((@@ROWCOUNT<>1) OR (@@ERROR<>0))
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('msUpdateEventAction: invalid eventid %d',18,-1,@eventid)
		RETURN 0
	END
	EXEC @rc = dbo.CreateActionHistory @ownerjobid, @actionidx, @eventid, @type
	IF ((@rc <> 0) OR (@@ERROR<>0))
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('msUpdateEventAction: CreateActionHistory failed, eventid %d, jobid %d,actionidx %d',18,-1,@eventid,@ownerjobid, @actionidx)
		RETURN 0
	END
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


