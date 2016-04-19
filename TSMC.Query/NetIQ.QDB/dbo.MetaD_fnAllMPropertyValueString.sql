IF OBJECT_ID ( 'dbo.MetaD_fnAllMPropertyValueString', 'IF' ) IS NOT NULL
DROP FUNCTION [dbo].[MetaD_fnAllMPropertyValueString]
GO


CREATE FUNCTION [dbo].[MetaD_fnAllMPropertyValueString](@propid uniqueidentifier)
RETURNS table
WITH ENCRYPTION
AS
RETURN (SELECT PropID,PropEntityID,PropValue,Status,RowStamp,ModTime FROM dbo.MPropertyValueString(nolock)
WHERE
PropID = @propid)


GO


