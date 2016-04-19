IF OBJECT_ID ( 'dbo.QDW_NameInsert', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[QDW_NameInsert]
GO


CREATE PROCEDURE [dbo].[QDW_NameInsert] 
	@servername varchar(255), 
	@sqlservername varchar(255), 
	@databasename varchar(255), 
	@version varchar(255),
	@description varchar(255) = NULL
WITH ENCRYPTION
AS
IF (@servername IS NULL) OR (@databasename IS NULL)
	RETURN -1
INSERT dbo.QDW_DTSTracking (RDBServerName, RDBSQLServerName, RDBDatabaseName, Version, Description)
VALUES (@servername, @sqlservername, @databasename, @version, @description)
IF (@@ROWCOUNT <> 1)
BEGIN
 RAISERROR('QDW_NameInsert: failed to insert record into QDW_DTSTracking',18,-1)
 RETURN -1
END
RETURN 0


GO


