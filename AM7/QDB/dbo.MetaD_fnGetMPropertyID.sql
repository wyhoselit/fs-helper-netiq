IF OBJECT_ID ( 'dbo.MetaD_fnGetMPropertyID', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[MetaD_fnGetMPropertyID]
GO


CREATE FUNCTION [dbo].[MetaD_fnGetMPropertyID](@name nvarchar(40),@entitytype  nvarchar(100))
RETURNS uniqueidentifier
WITH ENCRYPTION
AS 
BEGIN
DECLARE @GID uniqueidentifier
SELECT @GID = PropID FROM dbo.MProperty(nolock) WHERE PropUName = UPPER(@name) AND 
		PropEntityType = dbo.MetaD_fnGetEntityID(@entitytype)
RETURN @GID
END


GO


