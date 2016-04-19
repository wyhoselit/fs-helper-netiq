IF OBJECT_ID ( 'dbo.MCVersLang_dtr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[MCVersLang_dtr]
GO


CREATE TRIGGER [dbo].[MCVersLang_dtr] ON dbo.MCVersLang
WITH ENCRYPTION
FOR DELETE 
AS
IF (@@ROWCOUNT=0) RETURN
DECLARE @mt int
EXEC master..nq_time @mt output
UPDATE dbo.modtime
  SET del=CASE WHEN @mt>del THEN @mt ELSE del END
  WHERE tabid=15 


GO


