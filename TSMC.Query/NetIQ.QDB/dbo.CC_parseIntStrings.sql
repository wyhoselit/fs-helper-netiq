IF OBJECT_ID ( 'dbo.CC_parseIntStrings', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_parseIntStrings]
GO






CREATE PROCEDURE [dbo].[CC_parseIntStrings] @STR varchar(8000)
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_parseIntStrings', @pidx output, @stime output
DECLARE @rc int

DECLARE @I          int
DECLARE @J          int
DECLARE @K          int



WHILE LEN(@STR) <> 0
BEGIN
	SET @J = CHARINDEX(',',@STR)     
	IF (@J = 0)
	BEGIN
		SET @I = cast(@STR as int)
		SET @STR = NULL
	END
	ELSE
	BEGIN
		SET @I = LEFT(@STR,@J-1)
		SET @STR = RIGHT(@STR,LEN(@STR)-@J)
	END
	INSERT INTO #parseIntStrings VALUES (@I)
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_parseIntStrings: Failed to INSERT INTO #parseIntStrings VALUES (@I(%d)).',
			18,-1,@I)
		SET @rc = -1
		GOTO ERROUT
	END
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0

ERROUT:
exec master..nqp_sp_error @pidx
RETURN @rc


GO


