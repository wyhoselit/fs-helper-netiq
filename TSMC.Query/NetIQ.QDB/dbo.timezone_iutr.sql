IF OBJECT_ID ( 'dbo.timezone_iutr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[timezone_iutr]
GO


CREATE TRIGGER [dbo].[timezone_iutr] ON dbo.timezone 
WITH ENCRYPTION
FOR INSERT,UPDATE 
AS
IF (@@ROWCOUNT=0) RETURN
DECLARE @mt int, @dataid int
EXEC master..nq_time @mt output
UPDATE dbo.timezone
  SET mt=@mt
  FROM inserted
  WHERE dbo.timezone.id = inserted.id
UPDATE dbo.modtime
  SET ins_upt=CASE WHEN @mt>ins_upt THEN @mt ELSE ins_upt END
  WHERE tabid=14 


GO


