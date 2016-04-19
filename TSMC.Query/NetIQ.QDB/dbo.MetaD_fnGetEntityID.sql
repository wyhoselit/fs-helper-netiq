IF OBJECT_ID ( 'dbo.MetaD_fnGetEntityID', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[MetaD_fnGetEntityID]
GO


CREATE FUNCTION [dbo].[MetaD_fnGetEntityID](@entitytype nvarchar(100))
RETURNS int
WITH ENCRYPTION
AS
BEGIN
DECLARE @ID int
SELECT @ID = PropEntityType FROM dbo.MPropertyEntityType(nolock) WHERE UPPER(PropEntityName) = UPPER(@entitytype)
RETURN @ID
END


GO


