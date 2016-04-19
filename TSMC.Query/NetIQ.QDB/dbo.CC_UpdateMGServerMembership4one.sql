IF OBJECT_ID ( 'dbo.CC_UpdateMGServerMembership4one', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_UpdateMGServerMembership4one]
GO




CREATE PROCEDURE [dbo].[CC_UpdateMGServerMembership4one] @localmgid int
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_UpdateMGServerMembership4one: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_UpdateMGServerMembership4one', @pidx output, @stime output
DECLARE @mt int
DECLARE @vsgid int
DECLARE @type int
DECLARE @cachemanagerid int
SET @cachemanagerid = 0
DECLARE @rc int
SET @rc = -1
DECLARE @ASSERT int
SET @ASSERT = 1 




CREATE TABLE #srvobjid (ObjID int NOT NULL UNIQUE, RootMachineObjID int NOT NULL)
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_UpdateMGServerMembership4one: Failed to create temp table #srvobjid.', 18,-1)
	SET @rc = -1
	GOTO ERROROUT
END

DECLARE mem_cursor CURSOR FOR
		SELECT VSGID, Type 
		FROM dbo.CC_MGMember 
		WHERE LocalMGID = @localmgid
OPEN mem_cursor
FETCH NEXT FROM mem_cursor INTO @vsgid, @type
WHILE (@@FETCH_STATUS = 0)
BEGIN
	EXEC @rc = dbo.CC_PopulateMemberServerToTempTablesrvobjid
	    @vsgid, @type, 1 
 		

		
		
		
		
		

		
		
		
		
		

	IF (@rc <> 0 OR @@ERROR <> 0)
	BEGIN
		IF (@rc IS NULL)
		BEGIN
			SET @rc = -1
		END
		GOTO ERROROUT
	END

	FETCH NEXT FROM mem_cursor INTO @vsgid, @type
END
DEALLOCATE mem_cursor




DECLARE @myerror int
DECLARE @myrowcount int
EXEC master..nq_time @mt output
DELETE dbo.CC_MGServer
	WHERE LocalMGID = @localmgid
	AND NOT EXISTS (SELECT 1 FROM #srvobjid
		WHERE dbo.CC_MGServer.SrvObjID = #srvobjid.ObjID)
SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
IF (@myerror <> 0)
BEGIN
	RAISERROR('CC_UpdateMGServerMembership4one: Failed to create temp table #srvobjid.', 18,-1)
	SET @rc = -1
	GOTO ERROROUT
END
IF (@myrowcount <> 0) 
BEGIN
	UPDATE dbo.CC_CMMGLastRetrievalTime_Server
		SET	FullRetrievalRequired_Server = 1
		WHERE CacheManagerID = @cachemanagerid
		AND LocalMGID = @localmgid
	SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
	IF (@myerror <> 0)
	BEGIN
		RAISERROR('CC_UpdateMGServerMembership4one: Fail to update FullRetrievalRequired_Server for cache manager %d @localmgid %d.',
			18,-1, @cachemanagerid, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END
	IF (@myrowcount <> 1)
	BEGIN
		RAISERROR('CC_UpdateMGServerMembership4one: @@ROWCOUNT (%d) should be 1 for update FullRetrievalRequired_Server for cache manager %d @localmgid %d.',
			18,-1, @myrowcount, @cachemanagerid, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END

	UPDATE dbo.CC_CMMGLastRetrievalTime_Event
		SET	FullRetrievalRequired_Event = 1
		WHERE CacheManagerID = @cachemanagerid
		AND LocalMGID = @localmgid
	SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
	IF (@myerror <> 0)
	BEGIN
		RAISERROR('CC_UpdateMGServerMembership4one: Fail to update FullRetrievalRequired_Event for cache manager %d @localmgid %d.',
			18,-1, @cachemanagerid, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END
	IF (@myrowcount <> 1)
	BEGIN
		RAISERROR('CC_UpdateMGServerMembership4one: @@ROWCOUNT (%d) should be 1 for update FullRetrievalRequired_Event for cache manager %d @localmgid %d.',
			18,-1, @myrowcount, @cachemanagerid, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END

	UPDATE dbo.CC_CMMGLastRetrievalTime_ObjType
		SET	FullRetrievalRequired_ObjType = 1
		WHERE CacheManagerID = @cachemanagerid
		AND LocalMGID = @localmgid
	SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
	IF (@myerror <> 0)
	BEGIN
		RAISERROR('CC_UpdateMGServerMembership4one: Fail to update FullRetrievalRequired_ObjType for cache manager %d @localmgid %d.',
			18,-1, @cachemanagerid, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END
	IF (@myrowcount <> 1)
	BEGIN
		RAISERROR('CC_UpdateMGServerMembership4one: @@ROWCOUNT (%d) should be 1 for update FullRetrievalRequired_ObjType for cache manager %d @localmgid %d.',
			18,-1, @myrowcount, @cachemanagerid, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END

	UPDATE dbo.CC_CMMGLastRetrievalTime_Job
		SET	FullRetrievalRequired_Job = 1
		WHERE CacheManagerID = @cachemanagerid
		AND LocalMGID = @localmgid
	SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
	IF (@myerror <> 0)
	BEGIN
		RAISERROR('CC_UpdateMGServerMembership4one: Fail to update FullRetrievalRequired_Job for cache manager %d @localmgid %d.',
			18,-1, @cachemanagerid, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END
	IF (@myrowcount <> 1)
	BEGIN
		RAISERROR('CC_UpdateMGServerMembership4one: @@ROWCOUNT (%d) should be 1 for update FullRetrievalRequired_Job for cache manager %d @localmgid %d.',
			18,-1, @myrowcount, @cachemanagerid, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END
END


INSERT INTO dbo.CC_MGServer
	SELECT DISTINCT @localmgid, t.ObjID, t.RootMachineObjID, @mt, 0, 0
	FROM #srvobjid t
	WHERE NOT EXISTS (SELECT 1 FROM dbo.CC_MGServer s
		WHERE t.ObjID = s.SrvObjID AND s.LocalMGID = @localmgid)
		
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_UpdateMGServerMembership4one: INSERT to MGServer failed (%d, %d, %d)',
		18,-1, @localmgid, @vsgid, @type)
	SET @rc = -1
	GOTO ERROROUT
END


IF (@ASSERT = 1)
BEGIN
	IF NOT EXISTS (SELECT 1 FROM dbo.CC_ManagementGroup
			WHERE LocalMGID = @localmgid
			AND MGServerRepopulationNeeded <> 0)
	BEGIN
		RAISERROR('CC_UpdateMGServerMembership4one: MGServerRepopulationNeeded for @localmgid %d should be 1',
			18,-1, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END
END
UPDATE dbo.CC_ManagementGroup
	SET MGServerRepopulationNeeded = 0,
		ModificationTime = @mt
	WHERE LocalMGID = @localmgid
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_UpdateMGServerMembership4one: UPDATE CC_ManagermentGroup failed @localmgid (%d).',
		18,-1, @localmgid)
	SET @rc = -1
	GOTO ERROROUT
END

GOTO OKOUT
OKOUT:
EXEC @rc = dbo.CC_UpholdSrvEventObjCount
IF (@rc <> 0)
BEGIN
	RAISERROR('CC_UpdateMGServerMembership4one: Failed in dbo.CC_UpholdSrvEventObjCount. @rc = %d.',
		18,-1, @rc)
	GOTO ERROROUT
END

IF (@ASSERT = 1)
BEGIN
        EXEC @rc = dbo.CC_verifyMG 'CC_UpdateMGServerMembership4one',
	    1 
        IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
        BEGIN
	        if (@rc IS NULL OR @rc = 0)
	        BEGIN
		        SET @rc = -1
	        END
	        GOTO ERROROUT
        END
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0

ERROROUT:
exec master..nqp_sp_error @pidx
RETURN @rc


GO


