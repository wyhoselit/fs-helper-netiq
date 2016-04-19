IF OBJECT_ID ( 'dbo.WebStopJob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[WebStopJob]
GO


CREATE PROCEDURE [dbo].[WebStopJob]
	@jobid int
WITH ENCRYPTION
AS
DECLARE @a int, @rc int
EXEC @rc = dbo.uiChangeJobStatus @jobid, 8, 1, @a out
RETURN @rc


GO


