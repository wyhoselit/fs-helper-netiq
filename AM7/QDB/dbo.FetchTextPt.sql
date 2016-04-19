IF OBJECT_ID ( 'dbo.FetchTextPt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchTextPt]
GO


CREATE PROCEDURE [dbo].[FetchTextPt]
	@textpt int,
	@textlength int OUTPUT
WITH ENCRYPTION
AS
SELECT @textlength = ISNULL(DATALENGTH(TextField),0)
	FROM dbo.TextPt
	WHERE TextPointerID = @textpt
IF (@@ROWCOUNT <> 1)
BEGIN
  RAISERROR('FetchTextPt: invalid textpointerid %d',18,-1,@textpt)
  RETURN -1
END

RETURN 0



GO


