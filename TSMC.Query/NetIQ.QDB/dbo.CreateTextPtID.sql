IF OBJECT_ID ( 'dbo.CreateTextPtID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateTextPtID]
GO


CREATE PROCEDURE [dbo].[CreateTextPtID]
	@textfieldid int,
	@textpointerid int OUT
WITH ENCRYPTION
AS
DECLARE @mt int, @now int
EXEC master..nq_time @mt out
EXEC master..nq_now @now out
IF (@textfieldid = -1)
BEGIN
	SELECT @textpointerid = -1
	RETURN 0
END

INSERT	dbo.TextPt (CreateTime, ModificationTime, TextField)
  SELECT @now, @mt, TextField FROM dbo.TextPt WHERE TextPointerID = @textfieldid
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CreateTextPtID: failed to insert TextPt',18,-1)
  RETURN -1
END

SELECT @textpointerid = @@IDENTITY
RETURN 0


GO


