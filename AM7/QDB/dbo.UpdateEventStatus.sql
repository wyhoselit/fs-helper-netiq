IF OBJECT_ID ( 'dbo.UpdateEventStatus', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateEventStatus]
GO


CREATE PROCEDURE [dbo].[UpdateEventStatus]
	@eventid int,
	@status int,
	@origstatus int,
	@actualstatus int output,
	@accountName nvarchar(256) = ''
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int, @rc int
exec master..nqp_sp_try 'UpdateEventStatus', @pidx output, @stime output

DECLARE @nq_debug int
EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	RAISERROR('failed dbo.GetGlobalPref 9999.', 18, -1)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

BEGIN TRANSACTION UpdateEventStatus
SAVE TRANSACTION UpdateEventStatus

EXEC @rc = dbo.UpdateEventStatusEx @eventid,@status,@origstatus,@actualstatus output, 0, @accountName
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	IF (@nq_debug = 1)
	BEGIN
		EXEC dbo.verifyEvent @eventid, 'UpdateEventStatus calls UpdateEventStatusEx and errout'
	END

	ROLLBACK TRANSACTION UpdateEventStatus
	COMMIT TRANSACTION UpdateEventStatus
	exec master..nqp_sp_error @pidx
	RETURN -1 
END

IF (@nq_debug = 1)
BEGIN
	EXEC dbo.verifyEvent @eventid, 'UpdateEventStatus calls UpdateEventStatusEx before commit'
	IF (@@trancount = 0) 
	BEGIN
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
END

COMMIT TRANSACTION UpdateEventStatus
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


