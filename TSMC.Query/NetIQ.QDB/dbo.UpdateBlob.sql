IF OBJECT_ID ( 'dbo.UpdateBlob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateBlob]
GO


CREATE PROCEDURE [dbo].[UpdateBlob]
	@blobid int,
	@comment varchar(255),
	@image image
WITH ENCRYPTION
AS
UPDATE dbo.blob
  SET comment=@comment, image=@image
  WHERE blobid=@blobid
IF (@@ERROR<>0 OR @@ROWCOUNT<>1)
BEGIN
  RAISERROR('UpdateBlob: failed to update blobid %d',18,-1,@blobid)
  RETURN -1
END
RETURN 0


GO


