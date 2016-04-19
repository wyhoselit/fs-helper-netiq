IF OBJECT_ID ( 'dbo.fnConvertTextToNText', 'TF' ) IS NOT NULL
DROP FUNCTION [dbo].[fnConvertTextToNText]
GO


CREATE FUNCTION fnConvertTextToNText(@textptr int)
RETURNS @r TABLE ( TextPointerID int,  NTextField    NTEXT )
WITH ENCRYPTION
AS
BEGIN
	INSERT into @r(TextPointerID, NTextField)
	SELECT TextPointerID, TextField FROM dbo.TextPt WHERE TextPointerID = @textptr 
	RETURN 
END


GO


