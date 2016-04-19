IF OBJECT_ID ( 'dbo.MetaD_fnGetMPropertyNameFromID', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[MetaD_fnGetMPropertyNameFromID]
GO


CREATE FUNCTION [dbo].[MetaD_fnGetMPropertyNameFromID](@propid uniqueidentifier)
RETURNS nvarchar(40)
WITH ENCRYPTION
AS 
BEGIN
DECLARE @name nvarchar(40)
SELECT @name = PropName FROM dbo.MProperty(nolock) WHERE PropID = @propid
RETURN @name
END


GO


