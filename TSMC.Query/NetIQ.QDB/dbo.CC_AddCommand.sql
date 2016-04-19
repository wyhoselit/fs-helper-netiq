IF OBJECT_ID ( 'dbo.CC_AddCommand', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_AddCommand]
GO


CREATE PROCEDURE [dbo].[CC_AddCommand] @commandid uniqueidentifier
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_AddCommand: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_AddCommand', @pidx output, @stime output
DECLARE @rc int
DECLARE @reccount int
DECLARE @strcommid varchar(255)

SET @reccount = 0
SET @rc = -1
SET @strcommid = CONVERT(varchar(255),@commandid)
SELECT @reccount = count(*) FROM [dbo].[CC_CommandExecuted] WHERE CommandID = @commandid
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_AddCommand: failed to SELECT CC_CommandExecuted %s.',18,-1,@strcommid)
	GOTO ERROROUT
END
IF (@reccount > 0)
BEGIN
	RAISERROR('CC_AddCommand: Command already exists %s.',18,-1,@strcommid)
	GOTO ERROROUT
END
ELSE
BEGIN
	BEGIN TRAN
	insert into [dbo].[CC_CommandExecuted] values (@commandid,GETUTCDATE(),null,null)
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_AddCommand: Command insert failed %s.',18,-1,@strcommid)
		GOTO ROLLBACKTRANS
	END
END
COMMIT TRAN
SET @rc = 0
exec master..nqp_sp_done @pidx, @stime
RETURN @rc

ROLLBACKTRANS:
ROLLBACK TRAN
ERROROUT:
exec master..nqp_sp_error @pidx
RETURN @rc


GO


