IF OBJECT_ID ( 'dbo.FetchBlob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchBlob]
GO


CREATE PROCEDURE [dbo].[FetchBlob]
	@blobid int,
	@comment varchar(255) output,
	@image_size int output
WITH ENCRYPTION
AS
SELECT @comment=comment, @image_size=DATALENGTH(image) FROM dbo.blob WHERE blobid=@blobid
IF (@@ROWCOUNT<>1)
BEGIN
  RAISERROR('FetchBlob: invalid blobid %d', 18, -1, @blobid)
  RETURN -1
END
RETURN 0


GO


