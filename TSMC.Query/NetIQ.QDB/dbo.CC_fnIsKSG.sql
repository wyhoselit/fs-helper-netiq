IF OBJECT_ID ( 'dbo.CC_fnIsKSG', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[CC_fnIsKSG]
GO




CREATE FUNCTION [dbo].[CC_fnIsKSG]
(
   @KSNAME     VARCHAR(256)
)
RETURNS INT
WITH ENCRYPTION
AS
BEGIN
   DECLARE @status INT

   IF (CHARINDEX(':', @KSNAME) > 0)
      RETURN 0

   SELECT @status = 
      CASE (Status & 512)
         WHEN 512 THEN 1
         ELSE 0
      END
   FROM VirtualKS WHERE Name = @KSNAME

   RETURN @status;
END


GO


