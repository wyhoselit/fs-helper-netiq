IF OBJECT_ID ( 'dbo.UpdateLicenseNo', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateLicenseNo]
GO


CREATE PROCEDURE [dbo].[UpdateLicenseNo]
	@license varbinary(255)
WITH ENCRYPTION
AS

UPDATE dbo.Site
  SET LicenseNo=@license
IF (@@ERROR <> 0)
BEGIN
  RAISERROR('UpdateLicenseNo: failed', 18, -1)
  RETURN -1
END
RETURN 0


GO


