IF OBJECT_ID ( 'dbo.getallicons', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[getallicons]
GO


CREATE PROCEDURE [dbo].[getallicons]
WITH ENCRYPTION
AS
SELECT iconid,name,description,format,platform,DATALENGTH(image),image FROM dbo.icon ORDER BY iconid


GO


