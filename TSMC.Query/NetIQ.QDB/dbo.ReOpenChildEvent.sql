IF OBJECT_ID ( 'dbo.ReOpenChildEvent', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[ReOpenChildEvent]
GO


CREATE PROCEDURE [dbo].[ReOpenChildEvent] @eventid int, @message varchar(40) = 'Reopened thru dbo.ReOpenChildEvent', @suppressObjEventReset int = 0
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @rc int
DECLARE @stime int, @pidx int
DECLARE @parenteventid int, @machinename varchar(128)
exec master..nqp_sp_try 'ReOpenEvents', @pidx output, @stime output
IF NOT EXISTS (SELECT 1 FROM dbo.Event WHERE Status in (1,2) AND EventID = @eventid AND ParentEventID IS NOT NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('ReOpenEvents: No non-open child events exists with EventID = %d', 18, -1, @eventid)
	RETURN -1
END 
BEGIN TRANSACTION ReOpenEvents
SAVE TRANSACTION ReOpenEvents

SELECT @parenteventid = ParentEventID, @machinename = MachineName FROM dbo.Event (NOLOCK) WHERE EventID = @eventid AND Status <> 0x80000000
IF ((@@ERROR<>0) OR (@@ROWCOUNT <> 1))
BEGIN
	ROLLBACK TRANSACTION ReOpenEvents
	COMMIT TRANSACTION ReOpenEvents
	exec master..nqp_sp_error @pidx
	RAISERROR('ReOpenEvents: Error while selecting parenteventid for EventID = %d', 18, -1, @eventid)
	RETURN -1
END

UPDATE dbo.Event
	SET Status = 0
	WHERE EventID in (@eventid, @parenteventid)
IF ((@@ERROR<>0) OR (@@ROWCOUNT <> 2))
BEGIN
	ROLLBACK TRANSACTION ReOpenEvents
	COMMIT TRANSACTION ReOpenEvents
	exec master..nqp_sp_error @pidx
	RAISERROR('ReOpenEvents: Error while updating Status for eventID = %d and parenteventid = %d', 18, -1, @eventid, @parenteventid)
	RETURN -1
END

EXEC @rc = dbo.CreateEventHistory @eventid, @message, 0, @machinename
IF ((@@ERROR<>0) OR (@rc <>0))
BEGIN
	ROLLBACK TRANSACTION ReOpenEvents
	COMMIT TRANSACTION ReOpenEvents
	exec master..nqp_sp_error @pidx
	RAISERROR('ReOpenEvents: Error while inserting event history for eventID = %d and parenteventid = %d', 18, -1, @eventid, @parenteventid)
	RETURN -1
END

IF (@suppressObjEventReset = 0)
BEGIN
	EXEC @rc = dbo.ResetEventAndJobCount
	IF ((@@ERROR<>0) OR (@rc <> 0))
	BEGIN
		ROLLBACK TRANSACTION ReOpenEvents
		COMMIT TRANSACTION ReOpenEvents
		exec master..nqp_sp_error @pidx
		RAISERROR('ReOpenEvents: Error while calling ResetEventAndJobCount for eventID = %d', 18, -1, @eventid)
		RETURN -1
	END

END

COMMIT TRANSACTION ReOpenEvents
exec master..nqp_sp_done @pidx, @stime  
RETURN 0


GO


