IF OBJECT_ID ( 'dbo.CC_MemberKSCount', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_MemberKSCount]
GO




CREATE PROCEDURE [dbo].[CC_MemberKSCount]
   @KSNAME          VARCHAR(256)  = '%',
   @VERSIONMASK     INT          = -1
WITH ENCRYPTION
AS
BEGIN
   IF (@KSNAME = '')
      SET @KSNAME = '%:%'
   ELSE
      SET @KSNAME = '%:' + @KSNAME

   DECLARE @count INT
   SELECT @count = COUNT(*) FROM VirtualKS (NOLOCK) WHERE Name LIKE @KSNAME AND VersID & @VERSIONMASK <> 0
   return @count
END


GO


