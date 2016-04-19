IF OBJECT_ID ( 'dbo.FetchOldRepositoryByCheckSum', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchOldRepositoryByCheckSum]
GO


CREATE PROCEDURE [dbo].[FetchOldRepositoryByCheckSum] @checksum varchar(255), @repositoryKey varchar(255) output, @blobid int output, @blobsize int output
WITH ENCRYPTION
AS
DECLARE @rc int
EXEC @rc = dbo.FetchOldSecurityKeyByCheckSum 1, @checksum, @repositoryKey output, @blobid output, @blobsize output
IF (@@ERROR<>0) OR (@rc <>0)
	RETURN -1
RETURN 0


GO


