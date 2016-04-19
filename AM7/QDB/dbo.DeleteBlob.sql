IF OBJECT_ID ( 'dbo.DeleteBlob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteBlob]
GO


CREATE PROCEDURE [dbo].[DeleteBlob]
	@blobid int
WITH ENCRYPTION
AS
DELETE dbo.blob WHERE blobid=@blobid
IF (@@ERROR<>0 OR @@ROWCOUNT<>1)
BEGIN
  RAISERROR('DeleteBlob: failed to delete blobid %d', 18, -1, @blobid)
  RETURN -1
END
RETURN 0


GO


