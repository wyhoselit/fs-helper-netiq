IF OBJECT_ID ( 'dbo.CC_fnConvertToExtName', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[CC_fnConvertToExtName]
GO




CREATE FUNCTION [dbo].[CC_fnConvertToExtName]
(
   @KSNAME     VARCHAR(256)
)
RETURNS VARCHAR(256)
WITH ENCRYPTION
AS
BEGIN
   DECLARE @ksgName VARCHAR(256)
   DECLARE @ksgID INT
   DECLARE @ksExtName VARCHAR(256)

   IF (CHARINDEX(':', @KSNAME) = 0)
      RETURN @KSNAME

   SELECT @ksgID = SUBSTRING(@KSNAME, 0, CHARINDEX(':', @KSNAME))
   SELECT @ksgName = Name FROM VirtualKS WHERE VirtualKSID = @ksgID
   SET @ksExtName = REPLACE(@KSNAME, @ksgID, @ksgName)
   RETURN @ksExtName
END


GO


