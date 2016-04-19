IF OBJECT_ID ( 'dbo.CC_OCDeletedMGMember_itr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[CC_OCDeletedMGMember_itr]
GO


CREATE TRIGGER [dbo].[CC_OCDeletedMGMember_itr] on dbo.CC_OCDeletedMGMember
WITH ENCRYPTION
FOR Insert
AS
DECLARE @mt int
EXEC master..nq_time @mt output
UPDATE dbo.CC_CMLastModFetchTime
	SET ModificationTime = @mt
	WHERE CacheManagerID = 0 
	AND TableName = 'CC_OCDeletedMGMember'
IF (@@ERROR <> 0)
	ROLLBACK TRANSACTION


GO


