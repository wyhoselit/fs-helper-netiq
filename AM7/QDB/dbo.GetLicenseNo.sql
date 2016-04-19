IF OBJECT_ID ( 'dbo.GetLicenseNo', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetLicenseNo]
GO


CREATE PROCEDURE [dbo].[GetLicenseNo]
	@license varbinary(255) output
WITH ENCRYPTION
AS
SELECT @license=LicenseNo FROM dbo.Site
RETURN 0


GO


