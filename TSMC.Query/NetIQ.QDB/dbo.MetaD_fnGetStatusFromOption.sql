IF OBJECT_ID ( 'dbo.MetaD_fnGetStatusFromOption', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[MetaD_fnGetStatusFromOption]
GO

CREATE FUNCTION dbo.MetaD_fnGetStatusFromOption(@IsSystem int = 0,@IsHidden int = 0,
										@IsToBeSynced int = 1,@IsGUIDEntityID int = 0)
RETURNS int
WITH ENCRYPTION
AS
BEGIN
	DECLARE @nRet int
	SET @nRet = 0
	IF (@IsSystem = 1)
	BEGIN
		SET @nRet = @nRet | dbo.MetaD_fnGetMPropertyStatusFromName('PROP_STATUS_SYSTEM')
	END
	IF (@IsHidden = 1)
	BEGIN
		SET @nRet = @nRet | dbo.MetaD_fnGetMPropertyStatusFromName('PROP_STATUS_HIDDEN')
	END
	IF (@IsToBeSynced = 0)
	BEGIN
		SET @nRet = @nRet | dbo.MetaD_fnGetMPropertyStatusFromName('PROP_STATUS_NOSYNC')
	END
	IF (@IsGUIDEntityID = 1)
	BEGIN
		SET @nRet = @nRet | dbo.MetaD_fnGetMPropertyStatusFromName('PROP_STATUS_ISGUIDENTITYID')
	END
	RETURN @nRet
END


GO


