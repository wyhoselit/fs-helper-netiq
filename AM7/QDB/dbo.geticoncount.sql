IF OBJECT_ID ( 'dbo.geticoncount', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[geticoncount]
GO


CREATE PROCEDURE [dbo].[geticoncount]
     @rowcount int output
WITH ENCRYPTION
AS
  SELECT @rowcount = count(iconid) FROM dbo.icon WHERE iconid < 10000


GO


