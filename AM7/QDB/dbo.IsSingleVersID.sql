IF OBJECT_ID ( 'dbo.IsSingleVersID', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[IsSingleVersID]
GO


CREATE FUNCTION [dbo].[IsSingleVersID] (@versmask int)
RETURNS BIT
WITH ENCRYPTION
AS
BEGIN
	DECLARE @isSingleVersID bit
	DECLARE @count int, @result int

	SET @isSingleVersID = 1
	IF (@versmask IS NULL)
		RETURN (1)
	SET @count = 0
	WHILE (@count < 30 )
	BEGIN
		SET @result = POWER(2, @count)
		IF (@versmask = @result) 
			RETURN (1)
		IF (@versmask < @result)
			RETURN (0)
		SET @count = @count + 1
	END
	RETURN (0)
END


GO


