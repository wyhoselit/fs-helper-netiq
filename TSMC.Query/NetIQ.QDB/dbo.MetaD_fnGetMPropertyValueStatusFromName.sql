IF OBJECT_ID ( 'dbo.MetaD_fnGetMPropertyValueStatusFromName', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[MetaD_fnGetMPropertyValueStatusFromName]
GO


CREATE FUNCTION [dbo].[MetaD_fnGetMPropertyValueStatusFromName](@Status nvarchar(50))
RETURNS int
WITH ENCRYPTION
AS
BEGIN
	DECLARE @nRet int
	SET @nRet = 0
	IF (@Status = N'PROPVALUE_STATUS_DELETED') SET @nRet = 0x8000000
	return @nRet
END


GO


