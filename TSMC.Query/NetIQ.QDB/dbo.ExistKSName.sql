IF OBJECT_ID ( 'dbo.ExistKSName', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[ExistKSName]
GO


CREATE PROCEDURE [dbo].[ExistKSName]
   @name VARCHAR(256),
   @versMask INT = -1,
   @langMask INT = -1,
   @exist INT OUTPUT
WITH ENCRYPTION
AS
   SET @name = dbo.CC_fnConvertToIntName(@name)
   IF EXISTS (SELECT 1 FROM VirtualKS WHERE Name = @name AND (VersID & @versMask) > 0 AND (LangID & @langMask) > 0)
      SET @exist = 1
   ELSE
      SET @exist = 0

   RETURN 0


GO


