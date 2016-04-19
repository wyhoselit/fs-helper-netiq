IF OBJECT_ID ( 'dbo.MetaD_fnGetMPropertyStatus', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[MetaD_fnGetMPropertyStatus]
GO





CREATE FUNCTION [dbo].[MetaD_fnGetMPropertyStatus](@propid uniqueidentifier)
RETURNS int
WITH ENCRYPTION
AS
BEGIN
	DECLARE @nRet int
	SELECT @nRet = Status from dbo.MProperty(nolock) where PropID = @propid
	RETURN @nRet
END


GO


