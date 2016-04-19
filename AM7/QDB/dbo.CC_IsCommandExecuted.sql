IF OBJECT_ID ( 'dbo.CC_IsCommandExecuted', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_IsCommandExecuted]
GO


CREATE PROCEDURE [dbo].[CC_IsCommandExecuted] @commandid uniqueidentifier, @executed int output
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_IsCommandExected', @pidx output, @stime output
DECLARE @rc int
DECLARE @reccount int
DECLARE @strcommid varchar(255)
SET @executed = 0
SET @rc=-1
SET @reccount=0
SELECT @strcommid=CONVERT(varchar(255),@commandid)
SELECT @reccount=count(*) FROM [dbo].[CC_CommandExecuted] WHERE CommandID = @commandid
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_IsCommandExecuted : Select on CC_CommandExecuted failed, %s',18,-1,@strcommid)
	GOTO ERROROUT
END
IF (@reccount > 0)
BEGIN
	SET @executed = 1
END

exec master..nqp_sp_done @pidx, @stime
SET @rc = 0
RETURN @rc

ERROROUT:
exec master..nqp_sp_error @pidx
RETURN @rc


GO


