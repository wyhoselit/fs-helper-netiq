IF OBJECT_ID ( 'dbo.CC_AddAMemberToMG', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_AddAMemberToMG]
GO




















CREATE PROCEDURE [dbo].[CC_AddAMemberToMG] @localmgid int, @vsgid int, @type int
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_AddAMemberToMG: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @mt int, @stime int, @pidx int
EXEC master..nq_time @mt output
exec master..nqp_sp_try 'CC_AddAMemberToMG', @pidx output, @stime output
DECLARE @ASSERT int
SET @ASSERT = 1
DECLARE @rc int
SET @rc = -1

IF (@localmgid = -1 OR @localmgid IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_AddAMemberToMG: @localmgid (%d) is invalid',
		18,-1, @localmgid)
	RETURN -1
END
IF NOT EXISTS (SELECT 1 FROM dbo.CC_ManagementGroup WHERE LocalMGID = @localmgid)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_AddAMemberToMG: failed to find CC_ManagementGroup %d',
		18,-1, @localmgid)
	RETURN -1
END

IF (@vsgid = -1) 
BEGIN
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
END

BEGIN TRANSACTION


IF EXISTS (SELECT 1 FROM dbo.CC_MGMember
	WHERE LocalMGID = @localmgid AND VSGID = @vsgid AND Type = @type)
BEGIN
	RAISERROR('CC_AddAMemberToMG: Member (%d,%d) existed in CC_ManagementGroup %d already',
		10,-1, @vsgid, @type, @localmgid)
	SET @rc = 0
	GOTO OKOUT
END


INSERT INTO dbo.CC_MGMember (LocalMGID, VSGID, Type) VALUES (@localmgid, @vsgid, @type)
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_AddAMemberToMG: INSERT to MGMember failed (%d, %d, %d)',
		18,-1, @localmgid, @vsgid, @type)
	SET @rc = -1
	GOTO ERROROUT
END

EXEC @rc = dbo.CC_AddToMGServer @localmgid, @vsgid, @type
IF (@rc <> 0 OR @@ERROR <> 0)
BEGIN
	GOTO ERROROUT
END

OKOUT:
IF (@ASSERT = 1)
BEGIN
        EXEC @rc = dbo.CC_verifyMG 'CC_AddAMemberToMG'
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
RETURN 0

ERROROUT:
ROLLBACK TRANSACTION
exec master..nqp_sp_error @pidx
RETURN @rc



GO


