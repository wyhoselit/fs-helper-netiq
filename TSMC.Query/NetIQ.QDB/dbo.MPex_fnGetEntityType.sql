IF OBJECT_ID ( 'dbo.MPex_fnGetEntityType', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[MPex_fnGetEntityType]
GO


CREATE FUNCTION [dbo].[MPex_fnGetEntityType](@entitytype nvarchar(100))
RETURNS int
WITH ENCRYPTION
AS
BEGIN
DECLARE @nret int

IF (UPPER(@entitytype) = N'JOB')
	SELECT @nret = 0
ELSE
	IF (UPPER(@entitytype) = N'KS')
		SELECT @nret = 1
	ELSE
		SELECT @nret = -1
RETURN @nret
END


GO


