IF OBJECT_ID ( 'dbo.MetaD_fnIsSystemMProperty', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[MetaD_fnIsSystemMProperty]
GO




CREATE FUNCTION [dbo].[MetaD_fnIsSystemMProperty](@nStatus int)
RETURNS int
WITH ENCRYPTION
AS
BEGIN
	DECLARE @nRet int
	SET @nRet = 0	
	IF (@nStatus & dbo.MetaD_fnGetMPropertyStatusFromName('PROP_STATUS_SYSTEM') <> 0)
	BEGIN
		SET @nRet = 1
	END
	RETURN @nRet
END


GO


