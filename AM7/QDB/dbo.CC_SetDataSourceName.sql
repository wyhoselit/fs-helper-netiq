IF OBJECT_ID ( 'dbo.CC_SetDataSourceName', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_SetDataSourceName]
GO


CREATE PROCEDURE [dbo].[CC_SetDataSourceName] @datasourcename varchar(255)
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_SetDataSourceName: You need to be an admin.',18,-1)
	RETURN -1
END
DECLARE @stime int, @pidx int
DECLARE @rc int

SET @rc = 0

exec master..nqp_sp_try 'CC_SetDataSourceName', @pidx output, @stime output

DECLARE @datasourcename_old varchar(255)
SELECT @datasourcename_old = ValueStr FROM dbo.CC_Parameter WHERE ParamName = 'DataSourceName'
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_SetDataSourceName: failed to SELECT @datasourcename_old = ValueStr FROM dbo.CC_Parameter.',18,-1)
	SET @rc = -1
	GOTO ERROROUT
END

IF (@datasourcename_old IS NOT NULL)
begin
	IF (@datasourcename_old <> @datasourcename)
	BEGIN
		RAISERROR('CC_SetDataSourceName: @datasourcename_old (%s) <> @datasourcename (%s).',
			18,-1, @datasourcename_old, @datasourcename)
		SET @rc = -1
		GOTO ERROROUT
	END
	ELSE 
	BEGIN
		SET @rc = 0
		GOTO OKOUT
	END
END

INSERT INTO dbo.CC_Parameter (ParamID, ParamName, Format, ValueStr) 
	VALUES (1, 'DataSourceName', 'String', @datasourcename)
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_SetDataSourceName: INSERT INTO dbo.CC_Parameter (1, ''DataSourceName'', ''String'', %s.',18,-1, @datasourcename)
	SET @rc = -1
	GOTO ERROROUT
END

OKOUT:
exec master..nqp_sp_done @pidx, @stime
RETURN @rc

ERROROUT:
exec master..nqp_sp_error @pidx
RETURN @rc


GO


