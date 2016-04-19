IF OBJECT_ID ( 'dbo.GetLeadingInteger', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetLeadingInteger]
GO


CREATE PROCEDURE [dbo].[GetLeadingInteger] 
	@str varchar(1000), 
	@intOut int output
WITH ENCRYPTION
AS
DECLARE @endpos int
DECLARE @float float
SELECT @endpos = PATINDEX( '%[^0-9]%' , @str ) 
IF (@endpos = 1) OR (@@ERROR<>0) OR (@endpos IS NULL)
BEGIN
	SET @intOut = NULL
	RETURN 0
END
IF (@endpos = 0) 
BEGIN
	SET @float = CAST(@str as float)
END
ELSE
BEGIN
	SET @endpos = @endpos -1
	SET @float = CAST(SUBSTRING(@str,1,@endpos) as float)
END
IF (@float>2147483647.0)
BEGIN
	SET @intOut = NULL
	RETURN 0
END
SET @intOut = CAST(@float as int)
RETURN 0


GO


