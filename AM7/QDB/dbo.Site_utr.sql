IF OBJECT_ID ( 'dbo.Site_utr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[Site_utr]
GO


CREATE TRIGGER [dbo].[Site_utr] ON dbo.Site 
WITH ENCRYPTION
FOR UPDATE 
AS
IF UPDATE(CreateTime)
BEGIN
  ROLLBACK TRANSACTION
  RAISERROR('One should not update Site.CreateTime', 18, -1)
END


GO


