IF OBJECT_ID ( 'dbo.Site_dtr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[Site_dtr]
GO


CREATE TRIGGER [dbo].[Site_dtr] ON dbo.Site 
WITH ENCRYPTION
FOR DELETE
AS
IF (@@ROWCOUNT<>0)
BEGIN
  ROLLBACK TRANSACTION
  RAISERROR('Delete operation to the Site table is not allowed.',18,-1)
END


GO


