IF OBJECT_ID ( 'dbo.CC_SyncEventsMode2', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_SyncEventsMode2]
GO





CREATE PROCEDURE [dbo].[CC_SyncEventsMode2] @localmgid int, @retrievalmode_p int = 1 output
WITH ENCRYPTION
AS
SET NOCOUNT ON
declare @rc int
SET @rc = -1
declare @mgguid uniqueidentifier

SELECT @mgguid = MGGUID FROM dbo.CC_ManagementGroup WHERE LocalMGID = @localmgid
IF (@@ERROR = 0 AND @@ROWCOUNT = 1)
BEGIN
	EXEC @rc = dbo.CC_SyncEventsMode @mgguid, @retrievalmode_p output
END
RETURN @rc 


GO


