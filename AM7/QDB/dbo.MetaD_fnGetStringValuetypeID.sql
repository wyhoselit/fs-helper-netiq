IF OBJECT_ID ( 'dbo.MetaD_fnGetStringValuetypeID', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[MetaD_fnGetStringValuetypeID]
GO


CREATE FUNCTION [dbo].[MetaD_fnGetStringValuetypeID]()
RETURNS int
WITH ENCRYPTION
AS 
BEGIN
DECLARE @valueid int
SELECT @valueid = PropValueType FROM dbo.MPropertyValueType(nolock) WHERE UPPER(PropValueName) = N'STRING'
RETURN @valueid
END


GO


