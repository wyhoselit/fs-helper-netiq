IF OBJECT_ID ( 'dbo.machineinfo_dtr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[machineinfo_dtr]
GO


CREATE TRIGGER [dbo].[machineinfo_dtr] ON dbo.machineinfo 
WITH ENCRYPTION
FOR DELETE 
AS
IF (@@ROWCOUNT=0) RETURN
DECLARE @mt int
EXEC master..nq_time @mt output
UPDATE dbo.modtime
  SET del=CASE WHEN @mt>del THEN @mt ELSE del END
  WHERE tabid=13 


GO


