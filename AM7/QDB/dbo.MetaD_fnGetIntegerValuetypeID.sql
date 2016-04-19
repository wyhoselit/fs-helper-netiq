IF OBJECT_ID ( 'dbo.MetaD_fnGetIntegerValuetypeID', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[MetaD_fnGetIntegerValuetypeID]
GO


CREATE FUNCTION [dbo].[MetaD_fnGetIntegerValuetypeID]()
RETURNS int
WITH ENCRYPTION
AS 
BEGIN
DECLARE @valueid int
SELECT @valueid = PropValueType FROM dbo.MPropertyValueType(nolock) WHERE UPPER(PropValueName) = N'INTEGER'
RETURN @valueid
END


GO


