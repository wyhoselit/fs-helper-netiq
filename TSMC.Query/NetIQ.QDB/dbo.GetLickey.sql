IF OBJECT_ID ( 'dbo.GetLickey', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetLickey]
GO


CREATE PROCEDURE [dbo].[GetLickey]
WITH ENCRYPTION
AS
SELECT lid,submittime,status,lickey FROM dbo.licensekey


GO


