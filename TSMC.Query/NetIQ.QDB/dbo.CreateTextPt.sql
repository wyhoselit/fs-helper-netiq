IF OBJECT_ID ( 'dbo.CreateTextPt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateTextPt]
GO


CREATE PROCEDURE [dbo].[CreateTextPt]
	@textfield text,
	@textpointerid int OUT
WITH ENCRYPTION
AS
DECLARE @mt int, @now int
EXEC master..nq_time @mt out
EXEC master..nq_now @now out
IF (ISNULL(DATALENGTH(@textfield),0) = 0) OR (@textfield IS NULL)
BEGIN
	SELECT @textpointerid = -1	
	RETURN 0
END
INSERT	dbo.TextPt (CreateTime, ModificationTime, TextField)
  VALUES	(@now, @mt, @textfield)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CreateTextPt: insert failed',18,-1)
  RETURN -1
END

SELECT 	@textpointerid = @@IDENTITY
RETURN 0


GO


