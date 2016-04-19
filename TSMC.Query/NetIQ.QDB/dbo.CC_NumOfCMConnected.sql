IF OBJECT_ID ( 'dbo.CC_NumOfCMConnected', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_NumOfCMConnected]
GO




CREATE PROCEDURE [dbo].[CC_NumOfCMConnected] @cachemanagername nvarchar(256)
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @count int
DECLARE @myerror int
DECLARE @rc int
SET @rc = -1

SELECT @count = COUNT(*) FROM dbo.CC_CacheManager WHERE Status & 0x08000000 = 0 AND Name <> @cachemanagername
SELECT @myerror = @@ERROR
IF @myerror <> 0
BEGIN
	IF (@myerror < 0)
	BEGIN
		SET @rc = @myerror
	END
	ELSE
	BEGIN
		SET @rc = -1
	END
END
ELSE
BEGIN
	SET @rc = @count
END
RETURN @rc


GO


