IF OBJECT_ID ( 'dbo.MPex_fnGetOverrideStatusFromName', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[MPex_fnGetOverrideStatusFromName]
GO


CREATE FUNCTION [dbo].[MPex_fnGetOverrideStatusFromName](@Status nvarchar(50))
RETURNS int
WITH ENCRYPTION
AS
BEGIN
	DECLARE @nRet int
	SET @nRet = 0
	IF (@Status = N'OVERRIDE_STATUS_DELETED') SET @nRet = 0x8000000
	return @nRet
END


GO


