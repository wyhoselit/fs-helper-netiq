IF OBJECT_ID ( 'dbo.CC_JobCount', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_JobCount]
GO




CREATE PROCEDURE [dbo].[CC_JobCount]
   @KSNAME          VARCHAR(256)  = '%',
   @VERSIONMASK     INT          = -1
WITH ENCRYPTION
AS
BEGIN
   IF (@KSNAME = '')
      SET @KSNAME = '%'
   ELSE
      SET @KSNAME = dbo.CC_fnConvertToIntName(@KSNAME)

   DECLARE @count INT
   SELECT @count = COUNT(*) FROM Job (NOLOCK) WHERE KSName LIKE @KSNAME AND VersID & @VERSIONMASK <> 0 AND ParentJobID > 0
   return @count
END


GO


