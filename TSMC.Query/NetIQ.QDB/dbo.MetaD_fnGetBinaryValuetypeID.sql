IF OBJECT_ID ( 'dbo.MetaD_fnGetBinaryValuetypeID', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[MetaD_fnGetBinaryValuetypeID]
GO


CREATE FUNCTION [dbo].[MetaD_fnGetBinaryValuetypeID]()
RETURNS int
WITH ENCRYPTION
AS 
BEGIN
DECLARE @valueid int
SELECT @valueid = PropValueType FROM dbo.MPropertyValueType(nolock) WHERE UPPER(PropValueName) = N'BINARY'
RETURN @valueid
END


GO


