IF OBJECT_ID ( 'dbo.FetchTextPtText', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchTextPtText]
GO


CREATE PROCEDURE [dbo].[FetchTextPtText]
	@textpt int
WITH ENCRYPTION
AS
SET NOCOUNT ON
SET TEXTSIZE 2147483647

SELECT TextField FROM dbo.TextPt (NOLOCK) WHERE TextPointerID = @textpt
IF (@@ROWCOUNT <> 1)
BEGIN
  RAISERROR('FetchTextPtText: invalid TextPointerID %d',18,-1,@textpt)
  RETURN -1
END

RETURN 0


GO


