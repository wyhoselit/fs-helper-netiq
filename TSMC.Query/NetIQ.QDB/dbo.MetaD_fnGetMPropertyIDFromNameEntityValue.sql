IF OBJECT_ID ( 'dbo.MetaD_fnGetMPropertyIDFromNameEntityValue', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[MetaD_fnGetMPropertyIDFromNameEntityValue]
GO


CREATE FUNCTION [dbo].[MetaD_fnGetMPropertyIDFromNameEntityValue](@name nvarchar(40),@entitytype  nvarchar(100),
				@valuetype nvarchar(100))
RETURNS uniqueidentifier
WITH ENCRYPTION
AS 
BEGIN
DECLARE @GID uniqueidentifier
SELECT @GID = PropID FROM dbo.MProperty(nolock) WHERE PropUName = UPPER(@name) AND PropEntityType = dbo.MetaD_fnGetEntityID(@entitytype)
						AND PropValueType = dbo.MetaD_fnGetValueID(@valuetype)
RETURN @GID
END


GO


