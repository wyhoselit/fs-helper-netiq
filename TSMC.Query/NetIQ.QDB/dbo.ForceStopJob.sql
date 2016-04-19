IF OBJECT_ID ( 'dbo.ForceStopJob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[ForceStopJob]
GO


CREATE PROCEDURE [dbo].[ForceStopJob]
	@jobid int
WITH ENCRYPTION
AS

DECLARE @mt int
EXEC master..nq_time @mt output
IF NOT EXISTS (SELECT * FROM dbo.Job WHERE JobID=@jobid AND Status&0x08000000=0)
BEGIN
  RAISERROR('ForceStopJob: invalid jobid %d', 18, -1, @jobid) 
  RETURN -1
END
UPDATE dbo.Job
  SET	Status = ((Status & 0xFFFFFF00) | 0x4 ),
	ModificationTime=@mt
  WHERE JobID=@jobid
IF (@@ERROR<>0)
BEGIN
  RAISERROR('ForceStopJob: failed to update status for job %d', 18, -1, @jobid)
  RETURN -1
END
RETURN 0


GO


