IF OBJECT_ID ( 'dbo.CC_AddMembersToManagementGroup', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_AddMembersToManagementGroup]
GO




CREATE PROCEDURE [dbo].[CC_AddMembersToManagementGroup]
	@mgguid 	uniqueidentifier, 
	@vsgid1  int, @type1	int, 
	@vsgid2  int = -1, @type2	int = NULL,
	@vsgid3  int = -1, @type3	int = NULL,
	@vsgid4  int = -1, @type4	int = NULL,
	@vsgid5  int = -1, @type5	int = NULL,
	@vsgid6  int = -1, @type6	int = NULL,
	@vsgid7  int = -1, @type7	int = NULL,
	@vsgid8  int = -1, @type8	int = NULL,
	@vsgid9  int = -1, @type9	int = NULL,
	@vsgid10 int = -1, @type10	int = NULL
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @mt int, @stime int, @pidx int
EXEC master..nq_time @mt output
exec master..nqp_sp_try 'CC_AddMembersToManagementGroup', @pidx output, @stime output
DECLARE @mgguidstr varchar(36)

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_AddMembersToManagementGroup: You need to be an admin.',18,-1)
	RETURN -1
END


IF NOT EXISTS (SELECT 1 FROM dbo.CC_ManagementGroup WHERE MGGUID = @mgguid)
BEGIN
	exec master..nqp_sp_error @pidx
	SET @mgguidstr = cast(@mgguid AS varchar(36))
	RAISERROR('CC_AddMembersToManagementGroup: failed to find CC_ManagementGroup %s.',
		18,-1, @mgguidstr)
	RETURN -1
END

DECLARE @localmgid int
SET @localmgid = -1
SELECT @localmgid = LocalMGID FROM dbo.CC_ManagementGroup WHERE MGGUID = @mgguid
IF (@localmgid < 1 OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	SET @mgguidstr = cast(@mgguid AS varchar(36))
	RAISERROR('CC_AddMembersToManagementGroup: failed to find @localmgid for MGGUID %s',
		18,-1,@mgguidstr)
	RETURN -1
END

DECLARE @rc int
SET @rc = -1

BEGIN TRANSACTION

EXEC @rc = dbo.CC_AddAMemberToMG @localmgid, @vsgid1, @type1
IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
BEGIN
	GOTO ERROROUT
END
IF (@vsgid1 = (-1))
BEGIN
	GOTO OKOUT
END

IF (@vsgid2 IS NULL) GOTO OKOUT 
EXEC @rc = dbo.CC_AddAMemberToMG @localmgid, @vsgid2, @type2
IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
BEGIN
	GOTO ERROROUT
END
IF (@vsgid2 = (-1))
BEGIN
	GOTO OKOUT
END

IF (@vsgid3 IS NULL) GOTO OKOUT 
EXEC @rc = dbo.CC_AddAMemberToMG @localmgid, @vsgid3, @type3
IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
BEGIN
	GOTO ERROROUT
END
IF (@vsgid3 = (-1))
BEGIN
	GOTO OKOUT
END

IF (@vsgid4 IS NULL) GOTO OKOUT 
EXEC @rc = dbo.CC_AddAMemberToMG @localmgid, @vsgid4, @type4
IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
BEGIN
	GOTO ERROROUT
END
IF (@vsgid4 = (-1))
BEGIN
	GOTO OKOUT
END

IF (@vsgid5 IS NULL) GOTO OKOUT 
EXEC @rc = dbo.CC_AddAMemberToMG @localmgid, @vsgid5, @type5
IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
BEGIN
	GOTO ERROROUT
END
IF (@vsgid5 = (-1))
BEGIN
	GOTO OKOUT
END

IF (@vsgid6 IS NULL) GOTO OKOUT 
EXEC @rc = dbo.CC_AddAMemberToMG @localmgid, @vsgid6, @type6
IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
BEGIN
	GOTO ERROROUT
END
IF (@vsgid6 = (-1))
BEGIN
	GOTO OKOUT
END

IF (@vsgid7 IS NULL) GOTO OKOUT 
EXEC @rc = dbo.CC_AddAMemberToMG @localmgid, @vsgid7, @type7
IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
BEGIN
	GOTO ERROROUT
END
IF (@vsgid7 = (-1))
BEGIN
	GOTO OKOUT
END

IF (@vsgid8 IS NULL) GOTO OKOUT 
EXEC @rc = dbo.CC_AddAMemberToMG @localmgid, @vsgid8, @type8
IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
BEGIN
	GOTO ERROROUT
END
IF (@vsgid8 = (-1))
BEGIN
	GOTO OKOUT
END

IF (@vsgid9 IS NULL) GOTO OKOUT 
EXEC @rc = dbo.CC_AddAMemberToMG @localmgid, @vsgid9, @type9
IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
BEGIN
	GOTO ERROROUT
END
IF (@vsgid9 = (-1))
BEGIN
	GOTO OKOUT
END

IF (@vsgid10 IS NULL) GOTO OKOUT 
EXEC @rc = dbo.CC_AddAMemberToMG @localmgid, @vsgid10, @type10
IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
BEGIN
	GOTO ERROROUT
END
IF (@vsgid10 = (-1))
BEGIN
	GOTO OKOUT
END





GOTO OKOUT

ERROROUT:
ROLLBACK TRANSACTION
exec master..nqp_sp_error @pidx
RETURN @rc

OKOUT:
COMMIT TRANSACTION
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


