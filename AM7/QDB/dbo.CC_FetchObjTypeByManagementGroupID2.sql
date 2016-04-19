IF OBJECT_ID ( 'dbo.CC_FetchObjTypeByManagementGroupID2', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_FetchObjTypeByManagementGroupID2]
GO




CREATE PROCEDURE [dbo].[CC_FetchObjTypeByManagementGroupID2] @localmgid int, 
	@rootsrvobjidlist varchar(3500) = NULL 
WITH ENCRYPTION
AS
SET NOCOUNT ON
declare @rc int
SET @rc = -1
declare @mgguid uniqueidentifier

SELECT @mgguid = MGGUID FROM dbo.CC_ManagementGroup WHERE LocalMGID = @localmgid
IF (@@ERROR = 0 AND @@ROWCOUNT = 1)
BEGIN
	EXEC @rc = dbo.CC_FetchObjTypeByManagementGroupID @mgguid, @rootsrvobjidlist
END
RETURN @rc 


GO


