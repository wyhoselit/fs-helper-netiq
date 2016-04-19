IF OBJECT_ID ( 'dbo.FetchChildrenFromParentJob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchChildrenFromParentJob]
GO


CREATE PROCEDURE [dbo].[FetchChildrenFromParentJob]
		@parentjobid int
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchChildrenFromParentJob', @pidx output, @stime output

IF NOT EXISTS (SELECT JobID FROM dbo.Job WHERE JobID=@parentjobid AND ParentJobID IS NULL AND Status&0x08000000=0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchChildrenFromParentJob: invalid parent jobid %d',18,-1,@parentjobid)
	RETURN -1
END

SELECT JobID, Status FROM dbo.Job (NOLOCK) WHERE ParentJobID = @parentjobid AND Status & 0x08000000 <> 0x08000000

exec master..nqp_sp_done @pidx, @stime
RETURN 0



GO


