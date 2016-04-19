IF OBJECT_ID ( 'dbo.MPex_fnGetRowStamp', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[MPex_fnGetRowStamp]
GO


CREATE FUNCTION [dbo].[MPex_fnGetRowStamp](@propname nvarchar(40),
			@proptype nvarchar(100),@entityid int)
RETURNS binary(8)
WITH ENCRYPTION
AS
BEGIN
DECLARE @ret binary(8)
DECLARE @propid uniqueidentifier
SELECT @ret = NULL
SELECT @propid = dbo.MetaD_fnGetMPropertyIDFromNameEntityValue(@propname,N'Computer',@proptype)
IF (@propid IS NOT NULL)
BEGIN
	
	IF (UPPER(@proptype) = N'INTEGER')
	BEGIN
		SELECT @ret = RowStamp FROM dbo.MPropertyValueInt WHERE PropID = @propid AND
				PropEntityID = @entityid AND 
				(Status & dbo.MetaD_fnGetMPropertyValueStatusFromName(N'PROPVALUE_STATUS_DELETED')
					= 0)
	END
	ELSE
	BEGIN
		IF (UPPER(@proptype) = N'STRING')
		BEGIN
			SELECT @ret = RowStamp FROM dbo.MPropertyValueString WHERE PropID = @propid AND
				PropEntityID = @entityid AND 
				(Status & dbo.MetaD_fnGetMPropertyValueStatusFromName(N'PROPVALUE_STATUS_DELETED')
					= 0)					
		END
		ELSE
		BEGIN
			IF (UPPER(@proptype) = N'FLOAT')
			BEGIN
				SELECT @ret = RowStamp FROM dbo.MPropertyValueFloat WHERE PropID = @propid AND
				PropEntityID = @entityid AND 
				(Status & dbo.MetaD_fnGetMPropertyValueStatusFromName(N'PROPVALUE_STATUS_DELETED')
					= 0)
			END
		END
	END
END
RETURN @ret
END


GO


