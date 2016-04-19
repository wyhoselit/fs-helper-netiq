IF OBJECT_ID ( 'dbo.FetchVirtualKSStatusByJobID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchVirtualKSStatusByJobID]
GO


CREATE PROCEDURE [dbo].[FetchVirtualKSStatusByJobID]
	@jobid int,
	@status int output
WITH ENCRYPTION
AS
SELECT @status=K.Status
  FROM dbo.Job J (NOLOCK),dbo.VirtualKS K (NOLOCK)
  WHERE J.JobID=@jobid AND J.KSName=K.Name
IF (@@ROWCOUNT<>1)
BEGIN
  RAISERROR('FetchKPStattusByJobID: invalid jobid %d',18,-1,@jobid)
  RETURN -1
END
RETURN 0


GO


