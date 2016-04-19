IF OBJECT_ID ( 'dbo.MPex_fnRestartJob', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[MPex_fnRestartJob]
GO


CREATE FUNCTION [dbo].[MPex_fnRestartJob](@propstamp binary(8),@laststamp binary(8))
RETURNS int
WITH ENCRYPTION
AS
BEGIN
DECLARE @ret int
IF (@propstamp IS NULL AND @laststamp IS NULL)
	SELECT @ret = 0
ELSE
BEGIN
	IF (@propstamp IS NOT NULL AND @laststamp IS NULL)
		SELECT @ret = 1
	ELSE
	BEGIN
		IF (@propstamp IS NULL AND @laststamp IS NOT NULL)
			SELECT @ret = 1
		ELSE
		BEGIN
			IF (@propstamp IS NOT NULL AND @laststamp IS NOT NULL)
			BEGIN
				IF (@propstamp > @laststamp)
					SELECT @ret = 1
				ELSE
					SELECT @ret = 0
			END
		END
	END
END
RETURN @ret
END


GO


