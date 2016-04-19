IF OBJECT_ID ( 'dbo.GetUniqID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetUniqID]
GO


CREATE PROCEDURE [dbo].[GetUniqID]
WITH ENCRYPTION
AS
DECLARE @rc int
UPDATE dbo.Site
  SET @rc = UniqID, UniqID=UniqID+1
RETURN @rc


GO


