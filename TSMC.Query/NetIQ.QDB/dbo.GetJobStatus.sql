IF OBJECT_ID ( 'dbo.GetJobStatus', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetJobStatus]
GO


CREATE PROCEDURE [dbo].[GetJobStatus]
	@jobid int,
	@status int out
WITH ENCRYPTION
AS
SELECT @status=Status
  FROM dbo.Job
  WHERE JobID=@jobid AND Status&0x08000000=0
IF (@@ROWCOUNT<>1 OR @@ERROR<>0)
BEGIN
  RAISERROR('GetJobStatus: invalid jobid %d',18,-1,@jobid)
  RETURN -1 
END
RETURN 0


GO


