IF OBJECT_ID ( 'dbo.GetMasterJobID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetMasterJobID]
GO


CREATE PROCEDURE [dbo].[GetMasterJobID]
	@jobid int,
	@masterjobid int output
WITH ENCRYPTION
AS
Begin
Declare @status int, @statflag int
DECLARE @stime int, @pidx int

exec master..nqp_sp_try 'GetMasterJobID', @pidx output, @stime output

SELECT @masterjobid = MasterJobID from dbo.Job (NOLOCK) Where JobID =  @jobid 
IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('GetMasterJobID: Failed to get MasterJobID for %d', 18, -1, @jobid)
	RETURN -1
END

IF  @masterjobid is NULL
Begin
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
End
EXEC dbo.GetGlobalPref 148 , @status output

exec master..nqp_sp_done @pidx, @stime
RETURN @status

End


GO


