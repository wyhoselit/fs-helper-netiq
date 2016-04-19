IF OBJECT_ID ( 'dbo.MetaD_fnGetFloatValuetypeID', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[MetaD_fnGetFloatValuetypeID]
GO


CREATE FUNCTION [dbo].[MetaD_fnGetFloatValuetypeID]()
RETURNS int
WITH ENCRYPTION
AS 
BEGIN
DECLARE @valueid int
SELECT @valueid = PropValueType FROM dbo.MPropertyValueType(nolock) WHERE UPPER(PropValueName) = N'FLOAT'
RETURN @valueid
END


GO


