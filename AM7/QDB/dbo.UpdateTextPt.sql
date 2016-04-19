IF OBJECT_ID ( 'dbo.UpdateTextPt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateTextPt]
GO


CREATE PROCEDURE [dbo].[UpdateTextPt]
	@textfield text,
	@textpointerid int
WITH ENCRYPTION
AS
DECLARE @mt int, @now int
EXEC master..nq_time @mt out
IF (ISNULL(DATALENGTH(@textfield),0) = 0) OR (@textfield IS NULL)
BEGIN
	RETURN 0
END
UPDATE dbo.TextPt
 SET ModificationTime = @mt,
     TextField = @textfield
  WHERE TextPointerID = @textpointerid
IF (@@ERROR<>0)
BEGIN
  RAISERROR('UpdateTextPt: insert failed',18,-1)
  RETURN -1
END
RETURN 0


GO


