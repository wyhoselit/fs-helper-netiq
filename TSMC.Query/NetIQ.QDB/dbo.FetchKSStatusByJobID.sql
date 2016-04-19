IF OBJECT_ID ( 'dbo.FetchKSStatusByJobID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchKSStatusByJobID]
GO


CREATE PROCEDURE [dbo].[FetchKSStatusByJobID]
	@jobid int,
	@status int output
WITH ENCRYPTION
AS
SELECT @status=K.Status
  FROM dbo.Job J,dbo.KS K
  WHERE J.JobID=@jobid 
    AND J.KSName = K.Name
	AND J.VersID = K.VersID
	AND J.LangID = K.LangID
	AND J.Status & 0x08000000=0
IF (@@ROWCOUNT<>1 OR @@ERROR<>0)
BEGIN
  RAISERROR('FetchKSStattusByJobID: invalid jobid %d',18,-1,@jobid)
  RETURN -1
END
RETURN 0


GO


