IF OBJECT_ID ( 'dbo.MetaD_fnAllMPropertyValueText', 'IF' ) IS NOT NULL
DROP FUNCTION [dbo].[MetaD_fnAllMPropertyValueText]
GO


CREATE FUNCTION [dbo].[MetaD_fnAllMPropertyValueText](@propid uniqueidentifier)
RETURNS table
WITH ENCRYPTION
AS
RETURN (SELECT PropID,PropEntityID,PropValue,Status,RowStamp,ModTime FROM dbo.MPropertyValueText(nolock)
WHERE
PropID = @propid)


GO


