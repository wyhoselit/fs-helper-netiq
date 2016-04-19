IF OBJECT_ID ( 'dbo.FetchSingleRepository', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchSingleRepository]
GO


CREATE PROCEDURE [dbo].[FetchSingleRepository] @repositoryKey varchar(255) output, @blobid int output, @blobsize int output
WITH ENCRYPTION
AS
DECLARE @rc int
EXEC @rc = dbo.FetchSecurityKey 1, @repositoryKey output, @blobid output, @blobsize output
IF (@@ERROR<>0) OR (@rc <>0)
	RETURN -1
RETURN 0


GO


