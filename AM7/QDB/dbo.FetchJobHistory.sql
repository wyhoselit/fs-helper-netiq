IF OBJECT_ID ( 'dbo.FetchJobHistory', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchJobHistory]
GO


CREATE PROCEDURE [dbo].[FetchJobHistory]
	@jobid int
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchJobHistory', @pidx output, @stime output
SELECT JobID, KSName, dbo.fnLookupUserNameFromSID(UserID),Operation, LogTime, VersID, BuildID, SourceID, Status, ModificationTime
	FROM dbo.JobHistory (NOLOCK)
	WHERE JobID = @jobid 
	ORDER BY ModificationTime  
IF (@@ERROR <> 0)
BEGIN
  RAISERROR('FetchJobHistory: Failed to retrieve JobHistory for jobid= %d',18,-1,@jobid)
  exec master..nqp_sp_error @pidx
  RETURN -1
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


