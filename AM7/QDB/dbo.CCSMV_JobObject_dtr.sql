IF OBJECT_ID ( 'dbo.CCSMV_JobObject_dtr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[CCSMV_JobObject_dtr]
GO


CREATE TRIGGER [dbo].[CCSMV_JobObject_dtr] ON dbo.JobObject 
WITH ENCRYPTION
FOR DELETE 
AS
IF (@@ROWCOUNT=0) RETURN

IF EXISTS(SELECT 1 FROM dbo.CC_CMLastModFetchTime (NOLOCK) WHERE TableName='JobObject' AND FullRetrievalRequired = 0)
BEGIN
	UPDATE dbo.CC_CMLastModFetchTime
		SET FullRetrievalRequired = 1 
		WHERE TableName='JobObject'	
END


GO


