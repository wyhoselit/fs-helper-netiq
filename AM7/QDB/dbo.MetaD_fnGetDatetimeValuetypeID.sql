IF OBJECT_ID ( 'dbo.MetaD_fnGetDatetimeValuetypeID', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[MetaD_fnGetDatetimeValuetypeID]
GO


CREATE FUNCTION [dbo].[MetaD_fnGetDatetimeValuetypeID]()
RETURNS int
WITH ENCRYPTION
AS 
BEGIN
DECLARE @valueid int
SELECT @valueid = PropValueType FROM dbo.MPropertyValueType(nolock) WHERE UPPER(PropValueName) = N'DATETIME'
RETURN @valueid
END


GO


