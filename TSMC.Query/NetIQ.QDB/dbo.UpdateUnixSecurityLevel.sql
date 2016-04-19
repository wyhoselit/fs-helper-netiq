IF OBJECT_ID ( 'dbo.UpdateUnixSecurityLevel', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateUnixSecurityLevel]
GO


CREATE PROCEDURE [dbo].[UpdateUnixSecurityLevel] @level int, @rowsdeleted int OUTPUT 
WITH ENCRYPTION 
AS
DECLARE @rc int
EXEC @rc = dbo.UpdateSecurityLevel 1, @level, @rowsdeleted OUTPUT 
IF (@@ERROR<>0) OR (@rc <>0)
	RETURN -1
RETURN 0


GO


