IF OBJECT_ID ( 'dbo.CC_RemoveManagementGroup', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_RemoveManagementGroup]
GO





CREATE PROCEDURE [dbo].[CC_RemoveManagementGroup] @mgguid uniqueidentifier
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_RemoveManagementGroup: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @mt int, @stime int, @pidx int
EXEC master..nq_time @mt output
exec master..nqp_sp_try 'CC_RemoveManagementGroup', @pidx output, @stime output
DECLARE @mgguidstr varchar(36)
DECLARE @rc int
DECLARE @mygroupmembercount int
DECLARE @ASSERT int
DECLARE @myrowcount int
DECLARE @myerror int
DECLARE @localmgid int
SET @localmgid = -1

IF NOT EXISTS (SELECT 1 FROM dbo.CC_ManagementGroup WHERE MGGUID = @mgguid)
BEGIN
	exec master..nqp_sp_done @pidx, @stime
	SET @mgguidstr = cast(@mgguid AS varchar(36))
	RAISERROR('CC_RemoveManagementGroup: failed to find MG with MGGUID %s',
		10,-1,@mgguidstr)
	RETURN 0 
END
SELECT @localmgid = LocalMGID FROM dbo.CC_ManagementGroup WHERE MGGUID = @mgguid
IF (@localmgid < 1 OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_done @pidx, @stime
	SET @mgguidstr = cast(@mgguid AS varchar(36))
	RAISERROR('CC_RemoveManagementGroup: failed to find @localmgid for MGGUID %s',
		10,-1,@mgguidstr)
	RETURN 0 
END


SET @rc = 0

BEGIN TRANSACTION

SELECT @mygroupmembercount = COUNT(*) FROM dbo.CC_MGMember WHERE LocalMGID = @localmgid 
IF (@mygroupmembercount <> 0) 
BEGIN
	
	DELETE dbo.CC_ViewCCSG_Modtime
		WHERE 
		EXISTS (SELECT 1 FROM dbo.CC_MGMember mb1 
				WHERE dbo.CC_ViewCCSG_Modtime.VSGID = mb1.VSGID
				AND   dbo.CC_ViewCCSG_Modtime.Type  = mb1.Type
				AND   mb1.LocalMGID = @localmgid)
		AND NOT EXISTS (SELECT 1 FROM dbo.CC_MGMember mb2 
				WHERE dbo.CC_ViewCCSG_Modtime.VSGID = mb2.VSGID
				AND   dbo.CC_ViewCCSG_Modtime.Type  = mb2.Type
				AND   mb2.LocalMGID <> @localmgid)
	SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
	IF (@ASSERT = 1 AND @myrowcount <> @mygroupmembercount)
	BEGIN
		RAISERROR('CC_RemoveManagementGroup: @myrowcount (%d) <> @mygroupmembercount (%d) for LocalMGID (%d)',
			18,-1, @myrowcount, @mygroupmembercount, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END
	
	IF (@myerror <> 0)
	BEGIN
		RAISERROR('CC_RemoveManagementGroup: failed to DELETE dbo.CC_ViewCCSG_Modtime mt for LocalMGID (%d)',18,-1, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END
END




DELETE dbo.CC_ManagementGroup		
	WHERE MGGUID = @mgguid

IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_RemoveManagementGroup: failed to DELETE LocalMGID (%d)',18,-1, @localmgid)
	SET @rc = -1
	GOTO ERROROUT
END

IF (@ASSERT = 1)
BEGIN
        EXEC @rc = dbo.CC_verifyMG 'CC_RemoveManagementGroup'
        IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
        BEGIN
	        if (@rc IS NULL OR @rc = 0)
	        BEGIN
		        SET @rc = -1
	        END
	        GOTO ERROROUT
        END
END
COMMIT TRANSACTION
exec master..nqp_sp_done @pidx, @stime
RETURN @rc

ERROROUT:
ROLLBACK TRANSACTION
exec master..nqp_sp_error @pidx
RETURN @rc


GO


