IF OBJECT_ID ( 'dbo.GetLicsum', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetLicsum]
GO


CREATE PROCEDURE [dbo].[GetLicsum]
WITH ENCRYPTION
AS
SELECT id,qty^0xAFB,expiration^0xAFB,viewname,displayname FROM dbo.licensesum


GO


