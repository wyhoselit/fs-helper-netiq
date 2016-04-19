IF OBJECT_ID ( 'dbo.CC_FetchJobPropCnt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_FetchJobPropCnt]
GO


CREATE PROCEDURE [dbo].[CC_FetchJobPropCnt]
	@jobid int,
	@versmask int OUTPUT
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @pjobid int , @rc int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_FetchJobPropCnt', @pidx output, @stime output

SELECT @pjobid = ParentJobID FROM dbo.Job WHERE JobID = @jobid AND Status & 0x08000000=0
IF (@@ROWCOUNT <> 1)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('Cannot fetch job property for JobID %d. Object may be deleted or invalid.', 18, -1, @jobid)
	RETURN -1011 
END

exec @rc = dbo.FetchJobPropCnt @jobid,@versmask output
exec master..nqp_sp_done @pidx, @stime
return @rc


GO


