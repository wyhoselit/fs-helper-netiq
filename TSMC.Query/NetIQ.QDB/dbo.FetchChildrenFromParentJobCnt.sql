IF OBJECT_ID ( 'dbo.FetchChildrenFromParentJobCnt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchChildrenFromParentJobCnt]
GO


CREATE PROCEDURE [dbo].[FetchChildrenFromParentJobCnt]
		@parentjobid int
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int, @rc int
exec master..nqp_sp_try 'FetchChildrenFromParentJobCnt', @pidx output, @stime output

IF NOT EXISTS (SELECT JobID FROM dbo.Job WHERE JobID=@parentjobid AND ParentJobID IS NULL AND Status&0x08000000=0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchChildrenFromParentJobCnt: invalid parent jobid %d',18,-1,@parentjobid)
	RETURN 0
END

SELECT @rc = COUNT(JobID) FROM dbo.Job (NOLOCK) WHERE ParentJobID = @parentjobid AND Status & 0x08000000 <> 0x08000000
exec master..nqp_sp_done @pidx, @stime
RETURN @rc


GO


