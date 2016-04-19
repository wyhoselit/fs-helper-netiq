IF OBJECT_ID ( 'dbo.MetaD_fnAllMPropertyValueInt', 'IF' ) IS NOT NULL
DROP FUNCTION [dbo].[MetaD_fnAllMPropertyValueInt]
GO


CREATE FUNCTION [dbo].[MetaD_fnAllMPropertyValueInt](@propid uniqueidentifier)
RETURNS table
WITH ENCRYPTION
AS
RETURN (SELECT PropID,PropEntityID,PropValue,Status,RowStamp,ModTime FROM dbo.MPropertyValueInt(nolock)
WHERE
PropID = @propid)


GO


