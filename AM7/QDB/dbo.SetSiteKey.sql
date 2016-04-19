IF OBJECT_ID ( 'dbo.SetSiteKey', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[SetSiteKey]
GO


CREATE PROCEDURE [dbo].[SetSiteKey]
	@sitekey varbinary(32)
WITH ENCRYPTION
AS
UPDATE dbo.Site SET SiteKey=@sitekey
IF (@@ERROR<>0)
BEGIN
  RAISERROR('SetSiteKey: failed',18,-1)
  RETURN -1
END
RETURN 0


GO


