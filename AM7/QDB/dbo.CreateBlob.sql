IF OBJECT_ID ( 'dbo.CreateBlob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateBlob]
GO


CREATE PROCEDURE [dbo].[CreateBlob]
	@blobid int output,
	@comment varchar (255),
	@image image
WITH ENCRYPTION
AS
INSERT dbo.blob (comment, image) VALUES (@comment, @image)
IF (@@ERROR <> 0)
BEGIN
  RAISERROR('CreateBlob: failed to insert',18,-1)
  RETURN -1
END
SELECT @blobid=@@IDENTITY
RETURN 0


GO


