IF OBJECT_ID ( 'dbo.CC_MonitoringPolicyCount', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_MonitoringPolicyCount]
GO




CREATE PROCEDURE [dbo].[CC_MonitoringPolicyCount]
   @KSGNAME         VARCHAR(40)  = '%'
WITH ENCRYPTION
AS
BEGIN
   IF (@KSGNAME = '')
      SET @KSGNAME = '%'

   DECLARE @count INT
   SELECT @count = COUNT(*) FROM MonitoringPolicy MP, VirtualKS KS (NOLOCK) WHERE MP.VirtualKSID = KS.VirtualKSID AND KS.Name LIKE @KSGNAME
   return @count
END


GO


