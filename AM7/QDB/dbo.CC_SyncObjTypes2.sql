IF OBJECT_ID ( 'dbo.CC_SyncObjTypes2', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_SyncObjTypes2]
GO


CREATE PROCEDURE [dbo].[CC_SyncObjTypes2] @localmgid int, @retrievalmode_p int = 3
WITH ENCRYPTION
AS
SET NOCOUNT ON
declare @rc int
SET @rc = -1
declare @mgguid uniqueidentifier

SELECT @mgguid = MGGUID FROM dbo.CC_ManagementGroup WHERE LocalMGID = @localmgid
IF (@@ERROR = 0 AND @@ROWCOUNT = 1)
BEGIN
	EXEC @rc = dbo.CC_SyncObjTypes @mgguid, @retrievalmode_p
END
RETURN @rc 


GO


