IF OBJECT_ID ( 'dbo.CC_licensekey_dtr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[CC_licensekey_dtr]
GO


CREATE TRIGGER [dbo].[CC_licensekey_dtr] ON dbo.licensekey 
WITH ENCRYPTION
FOR DELETE 
AS
IF (@@ROWCOUNT=0) RETURN
DECLARE @mt int
EXEC master..nq_time @mt output
UPDATE dbo.CC_CMLastModFetchTime
  SET ModificationTime=CASE WHEN @mt>ModificationTime THEN @mt ELSE ModificationTime END
  WHERE TableName='licensekey'


GO


