IF OBJECT_ID ( 'dbo.Site_itr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[Site_itr]
GO


CREATE TRIGGER [dbo].[Site_itr] ON dbo.Site 
WITH ENCRYPTION
FOR INSERT
AS
IF ((SELECT COUNT(*) FROM dbo.Site) <> 1)
BEGIN
  ROLLBACK TRANSACTION
  RAISERROR('Only one row is allowed in the Site table',18,-1)
  RETURN
END


GO


