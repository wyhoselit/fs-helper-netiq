IF OBJECT_ID ( 'dbo.MetaD_fnGetTextValuetypeID', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[MetaD_fnGetTextValuetypeID]
GO


CREATE FUNCTION [dbo].[MetaD_fnGetTextValuetypeID]()
RETURNS int
WITH ENCRYPTION
AS 
BEGIN
DECLARE @valueid int
SELECT @valueid = PropValueType FROM dbo.MPropertyValueType(nolock) WHERE UPPER(PropValueName) = N'TEXT'
RETURN @valueid
END


GO


