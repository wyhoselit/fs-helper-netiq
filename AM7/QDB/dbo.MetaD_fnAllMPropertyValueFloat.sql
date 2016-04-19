IF OBJECT_ID ( 'dbo.MetaD_fnAllMPropertyValueFloat', 'IF' ) IS NOT NULL
DROP FUNCTION [dbo].[MetaD_fnAllMPropertyValueFloat]
GO


CREATE FUNCTION [dbo].[MetaD_fnAllMPropertyValueFloat](@propid uniqueidentifier)
RETURNS table
WITH ENCRYPTION
AS
RETURN (SELECT PropID,PropEntityID,PropValue,Status,RowStamp,ModTime FROM dbo.MPropertyValueFloat(nolock)
WHERE
PropID = @propid)


GO


