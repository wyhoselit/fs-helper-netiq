IF OBJECT_ID ( 'dbo.ForceDeleteJob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[ForceDeleteJob]
GO


CREATE PROCEDURE [dbo].[ForceDeleteJob]
	@jobid int
WITH ENCRYPTION
AS
DECLARE @mt int, @rc int, @parentjobid int
EXEC master..nq_time @mt output

SELECT @parentjobid=ParentJobID FROM dbo.Job WHERE JobID=@jobid AND Status&0x08000000=0
IF (@@ROWCOUNT <> 1)
BEGIN
  RAISERROR('ForceDeleteJob: invalid jobid %d', 18, -1, @jobid)
  RETURN -1
END

IF (@parentjobid IS NULL)
  EXEC dbo.del_parentjob @jobid, 0
ELSE
  EXEC dbo.del_childjob @jobid, 0

RETURN 0


GO


