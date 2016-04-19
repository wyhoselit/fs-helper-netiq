IF OBJECT_ID ( 'dbo.timezone_dtr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[timezone_dtr]
GO


CREATE TRIGGER [dbo].[timezone_dtr] ON dbo.timezone 
WITH ENCRYPTION
FOR DELETE 
AS
IF (@@ROWCOUNT=0) RETURN
DECLARE @mt int
EXEC master..nq_time @mt output
UPDATE dbo.modtime
  SET del=CASE WHEN @mt>del THEN @mt ELSE del END
  WHERE tabid=14 


GO


