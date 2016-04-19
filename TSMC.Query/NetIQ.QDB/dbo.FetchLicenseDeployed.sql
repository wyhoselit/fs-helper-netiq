IF OBJECT_ID ( 'dbo.FetchLicenseDeployed', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchLicenseDeployed]
GO


CREATE PROCEDURE [dbo].[FetchLicenseDeployed]
WITH ENCRYPTION
AS
SELECT id, viewname, displayname, qty
 FROM dbo.LicenseDeployed (NOLOCK)

  WHERE licqty <> -89898989
   ORDER BY id


GO


