IF OBJECT_ID ( 'dbo.MetaD_fnAllMPropertyValueDatetime', 'IF' ) IS NOT NULL
DROP FUNCTION [dbo].[MetaD_fnAllMPropertyValueDatetime]
GO


CREATE FUNCTION [dbo].[MetaD_fnAllMPropertyValueDatetime](@propid uniqueidentifier)
RETURNS table
WITH ENCRYPTION
AS
RETURN (SELECT PropID,PropEntityID,PropValue,Status,RowStamp,ModTime FROM dbo.MPropertyValueDatetime(nolock)
WHERE
PropID = @propid)


GO


