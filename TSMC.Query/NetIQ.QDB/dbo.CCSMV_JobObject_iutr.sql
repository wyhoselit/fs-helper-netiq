IF OBJECT_ID ( 'dbo.CCSMV_JobObject_iutr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[CCSMV_JobObject_iutr]
GO


CREATE TRIGGER [dbo].[CCSMV_JobObject_iutr] ON dbo.JobObject 
WITH ENCRYPTION
FOR INSERT,UPDATE 
AS
IF (@@ROWCOUNT=0) RETURN

DECLARE @mt int, @dataid int
EXEC master..nq_time @mt output

UPDATE dbo.CC_CMLastModFetchTime
	SET ModificationTime=CASE WHEN @mt>ModificationTime THEN @mt ELSE ModificationTime END
	WHERE TableName='JobObject'



GO


