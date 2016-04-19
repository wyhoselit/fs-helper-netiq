IF OBJECT_ID ( 'dbo.MetaD_fnGetValueID', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[MetaD_fnGetValueID]
GO


CREATE FUNCTION [dbo].[MetaD_fnGetValueID](@valuetype nvarchar(100))
RETURNS int
WITH ENCRYPTION
AS 
BEGIN
DECLARE @ID int
SELECT @ID = PropValueType FROM dbo.MPropertyValueType(nolock) WHERE UPPER(PropValueName) = UPPER(@valuetype)
RETURN @ID
END


GO


