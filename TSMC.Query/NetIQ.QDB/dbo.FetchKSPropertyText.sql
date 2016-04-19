IF OBJECT_ID ( 'dbo.FetchKSPropertyText', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchKSPropertyText]
GO


CREATE PROCEDURE [dbo].[FetchKSPropertyText]
	@pt1 int = 0,
	@pt2 int = 0,
	@pt3 int = 0,
	@pt4 int = 0,
	@pt5 int = 0,
	@pt6 int = 0,
	@pt7 int = 0,
	@pt8 int = 0,
	@pt9 int = 0,
	@pt10 int = 0
WITH ENCRYPTION
AS


SET NOCOUNT ON
SET TEXTSIZE 2147483647

SELECT TextPointerID, TextField FROM dbo.TextPt 
	WHERE 	TextPointerID = @pt1
		OR	TextPointerID = @pt2
		OR	TextPointerID = @pt3
		OR	TextPointerID = @pt4
		OR	TextPointerID = @pt5
		OR	TextPointerID = @pt6
		OR	TextPointerID = @pt7
		OR	TextPointerID = @pt8
		OR	TextPointerID = @pt9
		OR	TextPointerID = @pt10
	ORDER	BY TextPointerID
RETURN 0


GO


