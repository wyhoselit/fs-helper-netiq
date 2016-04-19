IF OBJECT_ID ( 'dbo.CC_UpdateEJobID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_UpdateEJobID]
GO


CREATE PROCEDURE [dbo].[CC_UpdateEJobID] @commandID uniqueidentifier,@EJobID varchar(255),
	@ParentJobID int
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_UpdateEJobID: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_UpdateEJobID', @pidx output, @stime output
DECLARE @rc int
DECLARE @reccount int
DECLARE @strcommid varchar(255)

SET @rc = -1

IF (@commandID is null)
BEGIN
	RAISERROR ('CC_UpdateEJobID: CommandID is null',18,-1)
	GOTO ERROROUT
END
SET @strcommid = CONVERT(varchar(255),@commandID)

IF (@EJobID is null)
BEGIN
	RAISERROR ('CC_UpdateEJobID: EJobID is null',18,-1)
	GOTO ERROROUT
END

IF (@ParentJobID is null)
BEGIN
	RAISERROR ('CC_UpdateEJobID: ParentJobID is null',18,-1)
	GOTO ERROROUT
END
SELECT @reccount = count(*) from dbo.Job where JobID = @ParentJobID or ParentJobID = @ParentJobID and Status & 0x08000000 = 0
IF (@@ERROR <> 0)
BEGIN
	RAISERROR ('CC_UpdateEJobID: Select on Job for ParentJobID failed, %d',18,-1,@ParentJobID)	
	GOTO ERROROUT
END

IF (@reccount < 2)
BEGIN
	RAISERROR ('CC_UpdateEJobID: No ParentJobID or Child found %d',18,-1,@ParentJobID)
	GOTO ERROROUT
END

BEGIN TRAN
UPDATE dbo.Job SET ReservedVarchar1 = @EJobID WHERE JobID = @ParentJobID or ParentJobID = @ParentJobID
IF (@@ERROR <> 0)
BEGIN
	RAISERROR ('CC_UpdateEJobID : Update Job failed ,PJobID=%d , EJobID=%s',18,-1,@ParentJobID,@EJobID)
	GOTO ROLLBACKTRAN
END

EXEC @rc = dbo.CC_AddCommand @commandID
IF (@@ERROR <> 0 or @rc <> 0)
BEGIN
	RAISERROR ('CC_UpdateEJobID : Call CC_AddCommand failed ,%s',18,-1,@strcommid)
	GOTO ROLLBACKTRAN
END

COMMIT TRAN
exec master..nqp_sp_done @pidx, @stime
SET @rc = 0
return @rc
ROLLBACKTRAN:
	ROLLBACK TRAN
ERROROUT:
	exec master..nqp_sp_error @pidx
	return @rc


GO


