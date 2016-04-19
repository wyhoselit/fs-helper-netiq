IF OBJECT_ID ( 'dbo.CC_UpdateMGServerMembership', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_UpdateMGServerMembership]
GO




CREATE PROCEDURE [dbo].[CC_UpdateMGServerMembership]
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_UpdateMGServerMembership: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_UpdateMGServerMembership', @pidx output, @stime output
DECLARE @mt int
EXEC master..nq_time @mt output
DECLARE @localmgid int
DECLARE @rc int
DECLARE @grc int
SET @grc = 0
DECLARE @ASSERT int
SET @ASSERT = 1





UPDATE dbo.CC_ManagementGroup
	SET MGServerRepopulationNeeded = 1
	FROM dbo.CC_ManagementGroup mg, dbo.ViewServerObject vso, dbo.CC_MGServer s, dbo.CC_RefreshTime r
	WHERE	vso.SrvObjID = s.SrvObjID
	AND	vso.Status & 0x08000000 <> 0
	AND	vso.ModificationTime > r.ServerMembershipLastRefreshTime - 5 
	AND	s.LocalMGID = mg.LocalMGID
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_UpdateMGServerMembership: Fail to UPDATE dbo.CC_ManagementGroup for View servers.',
		18,-1)
	SET @grc = -1
	
END

UPDATE dbo.CC_ManagementGroup
	SET MGServerRepopulationNeeded = 1
	FROM dbo.CC_ManagementGroup mg, dbo.CC_SGServerObject sso, dbo.CC_MGServer s, dbo.CC_RefreshTime r
	WHERE	sso.SrvObjID = s.SrvObjID
	AND	sso.Status & 0x08000000 <> 0 
	AND	sso.ModificationTime > r.ServerMembershipLastRefreshTime - 5 
	AND	s.LocalMGID = mg.LocalMGID
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_UpdateMGServerMembership: Fail to UPDATE dbo.CC_ManagementGroup for SG servers.',
		18,-1)
	SET @grc = -1
	
END

DECLARE mg_cursor CURSOR FOR
		SELECT LocalMGID
		FROM dbo.CC_ManagementGroup 
		WHERE MGServerRepopulationNeeded = 1
OPEN mg_cursor
FETCH NEXT FROM mg_cursor INTO @localmgid
WHILE (@@FETCH_STATUS = 0)
BEGIN
	EXEC @rc = dbo.CC_UpdateMGServerMembership4one @localmgid
	IF (@rc <> 0)
	BEGIN
		SET @grc = @rc
	END
	
	FETCH NEXT FROM mg_cursor INTO @localmgid
END
DEALLOCATE mg_cursor




INSERT INTO dbo.CC_MGServer (LocalMGID, SrvObjID, RootMachineObjID)
	SELECT DISTINCT m.LocalMGID, vso.SrvObjID, vso.MachObjID
	FROM dbo.ViewServerObject vso, dbo.CC_RefreshTime r, dbo.CC_MGMember m
	WHERE vso.ModificationTime > r.ServerMembershipLastRefreshTime - 5 
	AND vso.Status & 0x08000000 = 0
	AND vso.ViewID = m.VSGID AND m.Type = 0
	AND vso.MachObjID IS NOT NULL 
	AND NOT EXISTS (SELECT 1 FROM dbo.CC_MGServer s 
		WHERE s.LocalMGID = m.LocalMGID
		AND s.SrvObjID = vso.SrvObjID)
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_UpdateMGServerMembership: Fail to INSERT INTO dbo.CC_MGServer for view servers.',
		18,-1)
	SET @grc = -1
	
END


INSERT INTO dbo.CC_MGServer (LocalMGID, SrvObjID, RootMachineObjID)
	SELECT DISTINCT m.LocalMGID, sso.SrvObjID, sso.MachObjID
	FROM dbo.CC_SGServerObject sso, dbo.CC_RefreshTime r, dbo.CC_MGMember m
	WHERE sso.ModificationTime > r.ServerMembershipLastRefreshTime - 5 
	AND sso.Status & 0x08000000 = 0
	AND sso.SGObjID = m.VSGID AND m.Type = 1
	AND NOT EXISTS (SELECT 1 FROM dbo.CC_MGServer s 
		WHERE s.LocalMGID = m.LocalMGID
		AND s.SrvObjID = sso.SrvObjID)
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_UpdateMGServerMembership: Fail to INSERT INTO dbo.CC_MGServer for SG servers.',
		18,-1)
	SET @grc = -1
	
END

EXEC @rc = dbo.CC_UpholdSrvEventObjCount
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_UpdateMGServerMembership: Fail in dbo.CC_UpholdSrvEventObjCount.',
		18,-1)
	SET @grc = -1
	
END

IF (@grc = 0)
BEGIN
	
	UPDATE dbo.CC_RefreshTime
		SET ServerMembershipLastRefreshTime = @mt
	IF (@@ERROR <> 0)
	BEGIN
		SET @grc = -1
		RAISERROR('CC_UpdateMGServerMembership: Fail to UPDATE dbo.CC_RefreshTime.',
		18,-1)
	END
END


IF (@ASSERT = 1)
BEGIN
        EXEC @rc = dbo.CC_verifyMG 'CC_UpdateMGServerMembership'
        IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
        BEGIN
	        if (@rc IS NULL OR @rc = 0)
	        BEGIN
		        SET @grc = -1
	        END
        END
END
exec master..nqp_sp_done @pidx, @stime
RETURN @grc


GO


