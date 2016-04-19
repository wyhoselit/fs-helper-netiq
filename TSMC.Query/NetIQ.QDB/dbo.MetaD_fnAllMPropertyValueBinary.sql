IF OBJECT_ID ( 'dbo.MetaD_fnAllMPropertyValueBinary', 'IF' ) IS NOT NULL
DROP FUNCTION [dbo].[MetaD_fnAllMPropertyValueBinary]
GO


CREATE FUNCTION [dbo].[MetaD_fnAllMPropertyValueBinary](@propid uniqueidentifier)
RETURNS table
WITH ENCRYPTION
AS
RETURN (SELECT PropID,PropEntityID,PropValue,Status,RowStamp,ModTime FROM dbo.MPropertyValueBinary(nolock)
WHERE
PropID = @propid)


GO


