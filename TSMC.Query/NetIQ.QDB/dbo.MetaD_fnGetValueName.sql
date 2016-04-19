IF OBJECT_ID ( 'dbo.MetaD_fnGetValueName', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[MetaD_fnGetValueName]
GO


CREATE FUNCTION [dbo].[MetaD_fnGetValueName](@valueid int)
RETURNS nvarchar(100)
WITH ENCRYPTION
AS 
BEGIN
DECLARE @name nvarchar(100)
SELECT @name = PropValueName FROM dbo.MPropertyValueType(nolock) WHERE PropValueType = @valueid
RETURN @name
END


GO


