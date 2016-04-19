IF OBJECT_ID ( 'dbo.CC_RemoveMemberFromManagementGroup', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_RemoveMemberFromManagementGroup]
GO




CREATE PROCEDURE [dbo].[CC_RemoveMemberFromManagementGroup]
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

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_RemoveMemberFromManagementGroup: You need to be an admin.',18,-1)
	RETURN -1
END
DECLARE @mt int, @stime int, @pidx int
EXEC master..nq_time @mt output
exec master..nqp_sp_try 'CC_RemoveMemberFromManagementGroup', @pidx output, @stime output
DECLARE @mgguidstr varchar(36)
DECLARE @vsgid11 int
DECLARE @type11 int
DECLARE @count int
DECLARE @myrowcount int
DECLARE @myerror int
DECLARE @cachemanagerid int
SET @cachemanagerid = 0

SET @vsgid11 = -1


IF NOT EXISTS (SELECT 1 FROM dbo.CC_ManagementGroup WHERE MGGUID = @mgguid)
BEGIN
	exec master..nqp_sp_error @pidx
	SET @mgguidstr = cast(@mgguid AS varchar(36))
	RAISERROR('CC_RemoveMemberFromManagementGroup: failed to find CC_ManagementGroup %s.',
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
	RAISERROR('CC_RemoveMemberFromManagementGroup: failed to find @localmgid for MGGUID %s',
		18,-1,@mgguidstr)
	RETURN -1
END

IF (@vsgid1 IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	SET @mgguidstr = cast(@mgguid AS varchar(36))
	RAISERROR('CC_RemoveMemberFromManagementGroup: @vsgid1 should not be NULL MGGUID %s',
		18,-1,@mgguidstr)
	RETURN -1
END

DECLARE @rc int
SET @rc = -1

BEGIN TRANSACTION

EXEC @rc = dbo.CC_RemoveAMemberFromMG @localmgid, @vsgid1, @type1
IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
BEGIN
	GOTO ERROROUT
END
IF (@vsgid1 = (-1))
BEGIN
	GOTO OKOUT
END

IF (@vsgid2 IS NULL) GOTO OKOUT 
EXEC @rc = dbo.CC_RemoveAMemberFromMG @localmgid, @vsgid2, @type2
IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
BEGIN
	GOTO ERROROUT
END
IF (@vsgid2 = (-1))
BEGIN
	GOTO OKOUT
END

IF (@vsgid3 IS NULL) GOTO OKOUT 
EXEC @rc = dbo.CC_RemoveAMemberFromMG @localmgid, @vsgid3, @type3
IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
BEGIN
	GOTO ERROROUT
END
IF (@vsgid3 = (-1))
BEGIN
	GOTO OKOUT
END

IF (@vsgid4 IS NULL) GOTO OKOUT 
EXEC @rc = dbo.CC_RemoveAMemberFromMG @localmgid, @vsgid4, @type4
IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
BEGIN
	GOTO ERROROUT
END
IF (@vsgid4 = (-1))
BEGIN
	GOTO OKOUT
END

IF (@vsgid5 IS NULL) GOTO OKOUT 
EXEC @rc = dbo.CC_RemoveAMemberFromMG @localmgid, @vsgid5, @type5
IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
BEGIN
	GOTO ERROROUT
END
IF (@vsgid5 = (-1))
BEGIN
	GOTO OKOUT
END

IF (@vsgid6 IS NULL) GOTO OKOUT 
EXEC @rc = dbo.CC_RemoveAMemberFromMG @localmgid, @vsgid6, @type6
IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
BEGIN
	GOTO ERROROUT
END
IF (@vsgid6 = (-1))
BEGIN
	GOTO OKOUT
END

IF (@vsgid7 IS NULL) GOTO OKOUT 
EXEC @rc = dbo.CC_RemoveAMemberFromMG @localmgid, @vsgid7, @type7
IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
BEGIN
	GOTO ERROROUT
END
IF (@vsgid7 = (-1))
BEGIN
	GOTO OKOUT
END

IF (@vsgid8 IS NULL) GOTO OKOUT 
EXEC @rc = dbo.CC_RemoveAMemberFromMG @localmgid, @vsgid8, @type8
IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
BEGIN
	GOTO ERROROUT
END
IF (@vsgid8 = (-1))
BEGIN
	GOTO OKOUT
END

IF (@vsgid9 IS NULL) GOTO OKOUT 
EXEC @rc = dbo.CC_RemoveAMemberFromMG @localmgid, @vsgid9, @type9
IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
BEGIN
	GOTO ERROROUT
END
IF (@vsgid9 = (-1))
BEGIN
	GOTO OKOUT
END

IF (@vsgid10 IS NULL) GOTO OKOUT 
EXEC @rc = dbo.CC_RemoveAMemberFromMG @localmgid, @vsgid10, @type10
IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
BEGIN
	GOTO ERROROUT
END
IF (@vsgid10 = (-1))
BEGIN
	GOTO OKOUT
END



IF (@vsgid11 IS NULL) GOTO OKOUT 
EXEC @rc = dbo.CC_RemoveAMemberFromMG @localmgid, @vsgid11, @type11
IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
BEGIN
	GOTO ERROROUT
END
IF (@vsgid11 = (-1))
BEGIN
	GOTO OKOUT
END





GOTO OKOUT

ERROROUT:
ROLLBACK TRANSACTION
exec master..nqp_sp_error @pidx
RETURN @rc

OKOUT:
SELECT @count = COUNT(*) FROM dbo.CC_MGMember WHERE LocalMGID = @localmgid
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_RemoveMemberFromManagementGroup: SELECT @count = COUNT(*) FROM dbo.CC_MGMember WHERE LocalMGID = @localmgid(%d) failed.',
		18,-1, @localmgid)
	SET @rc = -1
	GOTO ERROROUT
END

IF (@count = 0) 
BEGIN
	
	DELETE dbo.CC_MGServer WHERE LocalMGID = @localmgid
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_RemoveMemberFromManagementGroup: Fail to delete all member servers for cache manager %d @localmgid %d.',
			18,-1, @cachemanagerid, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END
	EXEC master..nq_time @mt output
	UPDATE dbo.CC_ManagementGroup
		SET	MGServerRepopulationNeeded = 0,
			ModificationTime = @mt
		WHERE LocalMGID = @localmgid
	IF (@@ERROR <> 0 OR @@ROWCOUNT <> 1)
	BEGIN
		RAISERROR('CC_RemoveMemberFromManagementGroup: UPDATE CC_ManagermentGroup failed @localmgid (%d).',
			18,-1, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END

	
	UPDATE dbo.CC_CMMGLastRetrievalTime_Server
		SET	LastRetrievalTime_Server = 0, 
			FullRetrievalRequired_Server = 1,
		        MyLastVSGModRefreshTime_Server = 0
		WHERE CacheManagerID = @cachemanagerid
		AND LocalMGID = @localmgid
	SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
	IF (@myerror <> 0)
	BEGIN
		RAISERROR('CC_RemoveMemberFromManagementGroup: Fail to update last server retrieval time for cache manager %d @localmgid %d.',
			18,-1, @cachemanagerid, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END
	IF (@myrowcount <> 1)
	BEGIN
		RAISERROR('CC_RemoveMemberFromManagementGroup: @@ROWCOUNT (%d) should be 1 for update last server retrieval time for cache manager %d @localmgid %d.',
			18,-1, @myrowcount, @cachemanagerid, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END

	UPDATE dbo.CC_CMMGLastRetrievalTime_Event
		SET	LastRetrievalTime_Event = 0, 
			FullRetrievalRequired_Event = 1,
		        MyLastVSGModRefreshTime_Event = 0
		WHERE CacheManagerID = @cachemanagerid
		AND LocalMGID = @localmgid
	SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
	IF (@myerror <> 0)
	BEGIN
		RAISERROR('CC_RemoveMemberFromManagementGroup: Fail to update last event retrieval time for cache manager %d @localmgid %d.',
			18,-1, @cachemanagerid, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END
	IF (@myrowcount <> 1)
	BEGIN
		RAISERROR('CC_RemoveMemberFromManagementGroup: @@ROWCOUNT (%d) should be 1 for update last event retrieval time for cache manager %d @localmgid %d.',
			18,-1, @myrowcount, @cachemanagerid, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END

	UPDATE dbo.CC_CMMGLastRetrievalTime_ObjType
		SET	LastRetrievalTime_ObjType = 0, 
			FullRetrievalRequired_ObjType = 1
		WHERE CacheManagerID = @cachemanagerid
		AND LocalMGID = @localmgid
	SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
	IF (@myerror <> 0)
	BEGIN
		RAISERROR('CC_RemoveMemberFromManagementGroup: Fail to update last object type retrieval time for cache manager %d @localmgid %d.',
			18,-1, @cachemanagerid, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END
	IF (@myrowcount <> 1)
	BEGIN
		RAISERROR('CC_RemoveMemberFromManagementGroup: @@ROWCOUNT (%d) should be 1 for update last object type retrieval time for cache manager %d @localmgid %d.',
			18,-1, @myrowcount, @cachemanagerid, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END

	UPDATE dbo.CC_CMMGLastRetrievalTime_Job
		SET	LastRetrievalTime_Job = 0, 
			FullRetrievalRequired_Job = 1,
		        MyLastVSGModRefreshTime_Job = 0
		WHERE CacheManagerID = @cachemanagerid
		AND LocalMGID = @localmgid
	SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
	IF (@myerror <> 0)
	BEGIN
		RAISERROR('CC_RemoveMemberFromManagementGroup: Fail to update last job retrieval time for cache manager %d @localmgid %d.',
			18,-1, @cachemanagerid, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END
	IF (@myrowcount <> 1)
	BEGIN
		RAISERROR('CC_RemoveMemberFromManagementGroup: @@ROWCOUNT (%d) should be 1 for update last job retrieval time for cache manager %d @localmgid %d.',
			18,-1, @myrowcount, @cachemanagerid, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END
END


COMMIT TRANSACTION
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


