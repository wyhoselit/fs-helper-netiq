IF OBJECT_ID ( 'dbo.CreateSingleRepository', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateSingleRepository]
GO


CREATE PROCEDURE [dbo].[CreateSingleRepository] @pwdval varchar(255), @checksum varchar(255), @blobval image
WITH ENCRYPTION
AS
DECLARE @rc int
EXEC @rc = dbo.CreateSecurityKey 1, @pwdval, @checksum, @blobval
IF (@@ERROR<>0) OR (@rc <>0)
	RETURN -1
RETURN 0


GO


