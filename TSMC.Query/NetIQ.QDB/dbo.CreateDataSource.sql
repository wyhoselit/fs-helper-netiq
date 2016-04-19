IF OBJECT_ID ( 'dbo.CreateDataSource', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateDataSource]
GO


CREATE PROCEDURE [dbo].[CreateDataSource] 
	@datasourcename varchar(255),
	@servername varchar(255),
	@databasename varchar(255),
	@subdatabasename varchar(255),
	@type int,
	@username varchar(255),
	@passwd varbinary(255)
WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int, @rc int
exec master..nqp_sp_try 'CreateDataSource', @pidx output, @stime output
IF(@type = 3)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateDataSource: Failed to create DataSource %s as Analysis Center type is not allowed', 18, -1, @datasourcename)
	RETURN -1
END
EXEC @rc = dbo.DeleteDataSource @datasourcename
IF (@rc <> 0)
BEGIN
    exec master..nqp_sp_error @pidx
	RAISERROR('CreateDataSource: Failed to delete DataSource %s', 18, -1, @datasourcename)
	RETURN -1
END
INSERT dbo.DataSource (DataSourceName, ServerName, DatabaseName, SubDatabaseName, Type, UserName, Passwd)
 VALUES (@datasourcename,@servername, @databasename, @subdatabasename, @type, @username, @passwd)
IF (@@ERROR <> 0)
BEGIN
    exec master..nqp_sp_error @pidx
	RAISERROR('CreateDataSource: Failed to call create new DataSource for DataSourcename = %s', 18, -1, @datasourcename)
	RETURN -1
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


