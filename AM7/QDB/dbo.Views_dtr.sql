IF OBJECT_ID ( 'dbo.Views_dtr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[Views_dtr]
GO


CREATE TRIGGER [dbo].[Views_dtr] ON dbo.Views 
WITH ENCRYPTION
FOR DELETE 
AS
IF (@@ROWCOUNT=0) RETURN
DECLARE @mt int
EXEC master..nq_time @mt output
UPDATE dbo.modtime
  SET del=CASE WHEN @mt>del THEN @mt ELSE del END
  WHERE tabid=6 
EXEC dbo.QDW_UpdateEndModTime 'Views', @mt


GO


