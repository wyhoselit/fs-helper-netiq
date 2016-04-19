IF OBJECT_ID ( 'dbo.DeleteJob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteJob]
GO


CREATE PROCEDURE [dbo].[DeleteJob]
	@jobid int,
	@sql_logon_type int = 0,
	@batch int = 0,
	@mpjob int = 0
WITH ENCRYPTION
AS


DECLARE @rc int
DECLARE @stime int, @pidx int
DECLARE @nq_debug int
exec master..nqp_sp_try 'DeleteJob', @pidx output, @stime output
EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	RAISERROR('failed dbo.GetGlobalPref 9999; @rc %d.', 18, -1, @rc)
	exec master..nqp_sp_error @pidx
	RETURN -1   
END
BEGIN TRANSACTION DeleteJob
SAVE TRANSACTION DeleteJob

EXEC @rc = dbo.DeleteJobEx @jobid, @sql_logon_type, @batch, @mpjob
IF (@@error<>0 OR @rc <> 0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION DeleteJob
	COMMIT TRANSACTION DeleteJob
	exec master..nqp_sp_error @pidx
	return -1
END
IF (@nq_debug = 1)
BEGIN
	EXEC dbo.verifyJob @jobid, 'DeleteJobEx'
	IF (@@trancount = 0) 
	BEGIN
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
END
COMMIT TRANSACTION DeleteJob
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


