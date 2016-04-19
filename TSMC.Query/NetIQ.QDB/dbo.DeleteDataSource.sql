IF OBJECT_ID ( 'dbo.DeleteDataSource', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteDataSource]
GO


CREATE PROCEDURE [dbo].[DeleteDataSource] 
	@datasourcename varchar(255)
WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int
exec master..nqp_sp_try 'DeleteDataSource', @pidx output, @stime output

DELETE dbo.DataSource
 WHERE DataSourceName = @datasourcename
IF (@@ERROR<>0)
BEGIN
    exec master..nqp_sp_error @pidx
	RAISERROR('DeleteDataSource: Failed to delete DataSource %s', 18, -1, @datasourcename)
	RETURN -1
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


