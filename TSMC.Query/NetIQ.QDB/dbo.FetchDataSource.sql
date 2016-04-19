IF OBJECT_ID ( 'dbo.FetchDataSource', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchDataSource]
GO


CREATE PROCEDURE [dbo].[FetchDataSource] 
	@string varchar(255), 
	@order int
WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int
exec master..nqp_sp_try 'FetchDataSource', @pidx output, @stime output


DELETE FROM dbo.DataSource WHERE Type = 3

IF (@order = 1)
BEGIN
	SELECT DataSourceName, ServerName, DatabaseName, SubDatabaseName, Type, UserName, Passwd
	 FROM dbo.DataSource
	  WHERE DataSourceName LIKE @string
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
END
IF (@order = 2)
BEGIN
	SELECT DataSourceName, ServerName, DatabaseName, SubDatabaseName, Type, UserName, Passwd
	 FROM dbo.DataSource
	  WHERE ServerName LIKE @string
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
END
IF (@order = 4)
BEGIN
	SELECT DataSourceName, ServerName, DatabaseName, SubDatabaseName, Type, UserName, Passwd
	 FROM dbo.DataSource
	  WHERE DatabaseName LIKE @string
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
END
IF (@order = 8)
BEGIN
	SELECT DataSourceName, ServerName, DatabaseName, SubDatabaseName, Type, UserName, Passwd
	 FROM dbo.DataSource
	  WHERE SubDatabaseName LIKE @string
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
END
IF (@order = 16)
BEGIN
	SELECT DataSourceName, ServerName, DatabaseName, SubDatabaseName, Type, UserName, Passwd
	 FROM dbo.DataSource
	  WHERE Type = CONVERT(int, @string)
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
END


GO


