IF OBJECT_ID ( 'dbo.FetchJobPropCnt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchJobPropCnt]
GO


CREATE PROCEDURE [dbo].[FetchJobPropCnt]
	@jobid int,
	@versmask int OUTPUT
WITH ENCRYPTION
AS
DECLARE @pjobid int, @cnt int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchJobPropCnt', @pidx output, @stime output

SELECT @pjobid = ParentJobID FROM dbo.Job WHERE JobID = @jobid AND Status & 0x08000000=0
IF (@@ROWCOUNT <> 1)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchJobPropCnt: invalid jobid %d', 18, -1, @jobid)
	RETURN -1011 
END

IF (@pjobid IS NOT NULL) 
BEGIN
	SELECT @versmask = 0 
	exec master..nqp_sp_done @pidx, @stime
	RETURN 1
END
ELSE  
BEGIN
	SELECT @versmask = SUM(DISTINCT(VersID)) FROM dbo.ParentJobProperty WHERE JobID = @jobid
	SELECT @cnt = COUNT(*) FROM dbo.ParentJobProperty WHERE JobID = @jobid 
	exec master..nqp_sp_done @pidx, @stime
	RETURN @cnt
END



GO


