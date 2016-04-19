IF OBJECT_ID ( 'dbo.FetchUnixSecurityLevel', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchUnixSecurityLevel]
GO


CREATE PROCEDURE [dbo].[FetchUnixSecurityLevel] @level int OUTPUT
WITH ENCRYPTION 
AS
DECLARE @rc int
EXEC @rc = dbo.FetchSecurityLevel 1, @level output
IF (@@ERROR<>0) OR (@rc <>0)
	RETURN -1
RETURN 0


GO


