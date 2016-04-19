IF OBJECT_ID ( 'dbo.MetaD_fnGetMPropertyStatusFromName', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[MetaD_fnGetMPropertyStatusFromName]
GO


CREATE FUNCTION [dbo].[MetaD_fnGetMPropertyStatusFromName](@Status nvarchar(50))
RETURNS int
WITH ENCRYPTION
AS
BEGIN
	DECLARE @nRet int
	SET @nRet = 0
	IF (@Status = N'PROP_STATUS_SYSTEM')	SET @nRet = 4
	ELSE IF (@Status = N'PROP_STATUS_HIDDEN')  SET @nRet = 1
	ELSE IF (@Status = N'PROP_STATUS_NOSYNC')  SET @nRet = 8
	ELSE IF (@Status = N'PROP_STATUS_ISGUIDENTITYID') SET @nRet = 2
	ELSE IF (@Status = N'PROP_STATUS_DELETED') SET @nRet = 0x8000000
	return @nRet
END


GO


