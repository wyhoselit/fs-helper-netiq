IF OBJECT_ID ( 'dbo.CC_licensekey_iutr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[CC_licensekey_iutr]
GO


CREATE TRIGGER [dbo].[CC_licensekey_iutr] ON dbo.licensekey 
WITH ENCRYPTION
FOR INSERT,UPDATE 
AS
IF (@@ROWCOUNT=0) RETURN
DECLARE @ASSERT int
SET @ASSERT = 1

IF (@ASSERT = 1) 
BEGIN
	DECLARE @count int
	SELECT @count = COUNT(*) FROM dbo.sysobjects o1 (NOLOCK), dbo.sysobjects o2 (NOLOCK) 
			WHERE o1.parent_obj = o2.id
			and o1.type = 'tr'
			and o2.name = 'licensekey'
	IF (@count > 2) 
	BEGIN
		RAISERROR('CC_licensekey_iutr: This trigger assume that this is the only IU_trigger on licensekey table.',18,-1)
		ROLLBACK TRANSACTION
		RETURN
	END
	
END
DECLARE @mt int, @dataid int
EXEC master..nq_time @mt output
UPDATE dbo.CC_CMLastModFetchTime
  SET ModificationTime=CASE WHEN @mt>ModificationTime THEN @mt ELSE ModificationTime END
  WHERE TableName='licensekey'


GO


