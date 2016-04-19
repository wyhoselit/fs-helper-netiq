IF OBJECT_ID ( 'dbo.UpdateJobErrorCountForMP', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateJobErrorCountForMP]
GO


CREATE PROCEDURE [dbo].[UpdateJobErrorCountForMP]
	@objid int,
	@counter int
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'UpdateJobErrorCountForMP', @pidx output, @stime output
BEGIN TRANSACTION UpdateJobErrorCountForMP
SAVE TRANSACTION UpdateJobErrorCountForMP
UPDATE dbo.MonitoringPolicy
	SET NumberOfRetry = @counter
	WHERE ObjID = @objid
IF (@@ERROR <>0)
BEGIN
	ROLLBACK TRANSACTION UpdateJobErrorCountForMP
	COMMIT TRANSACTION UpdateJobErrorCountForMP
	RAISERROR('UpdateJobErrorCountForMP: Error updating MP Job error count for ObjID = %d', 18, -1, @objid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END
UPDATE dbo.JobErrorCount
	SET HasBeenPolled = 0
	WHERE HasBeenPolled <> 0
IF (@@ERROR <>0)
BEGIN
	ROLLBACK TRANSACTION UpdateJobErrorCountForMP
	COMMIT TRANSACTION UpdateJobErrorCountForMP
	RAISERROR('UpdateJobErrorCountForMP: Error updating JobErrorCount.HasBeenPolled to 0', 18, -1)
	exec master..nqp_sp_error @pidx
	RETURN -1
END
COMMIT TRANSACTION UpdateJobErrorCountForMP
exec master..nqp_sp_done @pidx, @stime  
RETURN 0


GO


