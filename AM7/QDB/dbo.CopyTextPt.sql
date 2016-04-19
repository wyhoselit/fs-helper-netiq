IF OBJECT_ID ( 'dbo.CopyTextPt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CopyTextPt]
GO


CREATE PROCEDURE [dbo].[CopyTextPt]
	@copytextpointerid int,
	@newtextpointerid int OUT
WITH ENCRYPTION
AS
DECLARE @mt int, @now int
EXEC master..nq_time @mt out
EXEC master..nq_now @now out
IF (@copytextpointerid = -1)
BEGIN
	SELECT 	@newtextpointerid = -1
	RETURN 0
END

INSERT	dbo.TextPt (CreateTime, ModificationTime, TextField)
  SELECT	@now, @mt, TextField FROM dbo.TextPt WHERE TextPointerID = @copytextpointerid
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CopyTextPt: failed to insert TextPt',18,-1)
  RETURN -1
END

SELECT 	@newtextpointerid = @@IDENTITY
RETURN 0


GO


