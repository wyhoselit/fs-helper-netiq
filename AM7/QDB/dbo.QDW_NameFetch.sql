IF OBJECT_ID ( 'dbo.QDW_NameFetch', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[QDW_NameFetch]
GO


CREATE PROCEDURE [dbo].[QDW_NameFetch] 
	@servername varchar(255) OUTPUT, 
	@sqlservername varchar(255) OUTPUT, 
	@databasename varchar(255) OUTPUT, 
	@version varchar(255) OUTPUT,
	@description varchar(255) OUTPUT
WITH ENCRYPTION
AS
SET ROWCOUNT 1
SELECT @servername = RDBServerName,  @sqlservername = RDBSQLServerName, @databasename = RDBDatabaseName , @description = Description,
  @version = Version
 FROM dbo.QDW_DTSTracking
  WHERE RDBServerName IS NOT NULL
  AND RDBDatabaseName IS NOT NULL
   ORDER BY idQDW_DTSTracking DESC
SET ROWCOUNT 0
IF @servername IS NULL 
   SELECT @servername = '', @databasename = '', @description = '', @version = '', @sqlservername = ''
RETURN 0


GO


