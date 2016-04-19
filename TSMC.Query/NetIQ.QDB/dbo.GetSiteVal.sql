IF OBJECT_ID ( 'dbo.GetSiteVal', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetSiteVal]
GO


CREATE PROCEDURE [dbo].[GetSiteVal]
	@id int,
	@val int output
WITH ENCRYPTION
AS
DECLARE @rc int
SELECT @rc = 0,@val = 0
IF (@id=1)
BEGIN
  SELECT @rc = 1 
  SELECT @val=CreateTime FROM dbo.Site 
  IF (@@ERROR <> 0)  SELECT @rc = -1
END
IF (@id=2)
BEGIN
  SELECT @rc = 1 
  SELECT @val=SiteID FROM dbo.Site
  IF (@@ERROR <> 0)  SELECT @rc = -1
END
IF (@rc=1)
  RETURN 0
ELSE
BEGIN
  RAISERROR('GetSiteVal: failed to get the value of id %d',18,-1,@id)
  RETURN -1
END


GO


