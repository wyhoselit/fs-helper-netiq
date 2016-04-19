IF OBJECT_ID ( 'dbo.MetaD_fnIsHiddenMProperty', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[MetaD_fnIsHiddenMProperty]
GO


CREATE FUNCTION [dbo].[MetaD_fnIsHiddenMProperty](@nStatus int)
RETURNS int
WITH ENCRYPTION
AS
BEGIN
	DECLARE @nRet int
	SET @nRet = 0	
	IF (@nStatus & dbo.MetaD_fnGetMPropertyStatusFromName(N'PROP_STATUS_HIDDEN') <> 0)
	BEGIN
		SET @nRet = 1
	END
	RETURN @nRet
END


GO


