IF OBJECT_ID ( 'dbo.CC_verifyMG', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_verifyMG]
GO


CREATE PROCEDURE [dbo].[CC_verifyMG] @caller varchar(40) = NULL, @checkCC_SGServerObject int = 0
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_verifyMG', @pidx output, @stime output
DECLARE @mt int
DECLARE @localmgid int
DECLARE @rc int
SET @rc = 0


	IF EXISTS (SELECT 1 FROM dbo.CC_CMMGLastRetrievalTime_Server
			WHERE LocalMGID NOT IN (SELECT LocalMGID 
				FROM dbo.CC_ManagementGroup))
	BEGIN
		RAISERROR('CC_verifyMG(@caller:%s): some LocalMGID from CC_CMMGLastRetrievalTime_Server does not exist in CC_ManagementGroup.',
			10,-1, @caller)
		SET @rc = -1
	END
	
	
	IF EXISTS (SELECT 1 FROM dbo.CC_CMMGLastRetrievalTime_Server
			WHERE CacheManagerID <> 0)
	BEGIN
		RAISERROR('CC_verifyMG(@caller:%s): some CacheManagerID from CC_CMMGLastRetrievalTime_Server is not 0.',
			10,-1, @caller)
		SET @rc = -1
	END

	IF EXISTS (SELECT 1 FROM dbo.CC_CMMGLastRetrievalTime_Event
			WHERE LocalMGID NOT IN (SELECT LocalMGID 
				FROM dbo.CC_ManagementGroup))
	BEGIN
		RAISERROR('CC_verifyMG(@caller:%s): some LocalMGID from CC_CMMGLastRetrievalTime_Event does not exist in CC_ManagementGroup.',
			10,-1, @caller)
		SET @rc = -1
	END
	
	
	IF EXISTS (SELECT 1 FROM dbo.CC_CMMGLastRetrievalTime_Event
			WHERE CacheManagerID <> 0)
	BEGIN
		RAISERROR('CC_verifyMG(@caller:%s): some CacheManagerID from CC_CMMGLastRetrievalTime_Event is not 0.',
			10,-1, @caller)
		SET @rc = -1
	END

	IF EXISTS (SELECT 1 FROM dbo.CC_CMMGLastRetrievalTime_Job
			WHERE LocalMGID NOT IN (SELECT LocalMGID 
				FROM dbo.CC_ManagementGroup))
	BEGIN
		RAISERROR('CC_verifyMG(@caller:%s): some LocalMGID from CC_CMMGLastRetrievalTime_Job does not exist in CC_ManagementGroup.',
			10,-1, @caller)
		SET @rc = -1
	END
	
	
	IF EXISTS (SELECT 1 FROM dbo.CC_CMMGLastRetrievalTime_Job
			WHERE CacheManagerID <> 0)
	BEGIN
		RAISERROR('CC_verifyMG(@caller:%s): some CacheManagerID from CC_CMMGLastRetrievalTime_Job is not 0.',
			10,-1, @caller)
		SET @rc = -1
	END


	IF EXISTS (SELECT 1 FROM CC_ManagementGroup
			WHERE LocalMGID NOT IN (SELECT LocalMGID 
				FROM dbo.CC_CMMGLastRetrievalTime_Server))
	BEGIN
		RAISERROR('CC_verifyMG(@caller:%s): some LocalMGID from CC_ManagementGroup does not exist in CC_CMMGLastRetrievalTime_Server.',
			10,-1, @caller)
		SET @rc = -1
	END

	IF EXISTS (SELECT 1 FROM CC_ManagementGroup
			WHERE LocalMGID NOT IN (SELECT LocalMGID 
				FROM dbo.CC_CMMGLastRetrievalTime_Event))
	BEGIN
		RAISERROR('CC_verifyMG(@caller:%s): some LocalMGID from CC_ManagementGroup does not exist in CC_CMMGLastRetrievalTime_Event.',
			10,-1, @caller)
		SET @rc = -1
	END

	IF EXISTS (SELECT 1 FROM CC_ManagementGroup
			WHERE LocalMGID NOT IN (SELECT LocalMGID 
				FROM dbo.CC_CMMGLastRetrievalTime_Job))
	BEGIN
		RAISERROR('CC_verifyMG(@caller:%s): some LocalMGID from CC_ManagementGroup does not exist in CC_CMMGLastRetrievalTime_Job.',
			10,-1, @caller)
		SET @rc = -1
	END


	IF EXISTS (SELECT 1 FROM dbo.CC_MGMember 
			WHERE LocalMGID NOT IN (SELECT LocalMGID 
				FROM dbo.CC_ManagementGroup))
	BEGIN
		RAISERROR('CC_verifyMG(@caller:%s): some LocalMGID from CC_MGMember does not exist in CC_ManagementGroup.',
			10,-1, @caller)
		SET @rc = -1
	END


	IF EXISTS (SELECT 1 FROM dbo.CC_MGServer 
			WHERE LocalMGID NOT IN (SELECT LocalMGID 
				FROM dbo.CC_ManagementGroup))
	BEGIN
		RAISERROR('CC_verifyMG(@caller:%s): some LocalMGID from CC_MGServer does not exist in CC_ManagementGroup.',
			10,-1, @caller)
		SET @rc = -1
	END
	
	
	

	CREATE TABLE #VMGServers (srvobjid int)
	INSERT INTO #VMGServers
		SELECT vso.SrvObjID 
		FROM dbo.ViewServerObject vso, dbo.CC_MGMember mb
		WHERE mb.Type = 0 
		AND mb.VSGID = vso.ViewID
		AND vso.Status & 0x08000000 = 0
		UNION
		SELECT sso.SrvObjID
		FROM dbo.CC_SGServerObject sso, dbo.CC_MGMember mb2
		WHERE mb2.Type = 1
		AND mb2.VSGID = sso.SGObjID
		AND sso.Status & 0x08000000 = 0

	IF EXISTS (SELECT 1 FROM dbo.CC_MGServer ms
			WHERE NOT EXISTS (SELECT 1 FROM #VMGServers s
				WHERE ms.SrvObjID = s.srvobjid))
	BEGIN
		IF (@caller <> 'CC_RemoveAMemberFromMG') 
		BEGIN
			RAISERROR('CC_verifyMG(@caller:%s): some servers from CC_MGServer does not exist in ViewServerObject or CC_SGServerObject. Such servers will be removed automatically.',
				10,-1, @caller)
			SELECT @localmgid = ms.LocalMGID FROM dbo.CC_MGServer ms 
				WHERE NOT EXISTS (SELECT 1 FROM #VMGServers s
					WHERE ms.SrvObjID = s.srvobjid)
			IF (@@ERROR <> 0 OR @@ROWCOUNT = 0)
			BEGIN
				RAISERROR('CC_verifyMG(@caller:%s): SELECT @localmgid failed.',
					10,-1, @caller)
			END
			ELSE
			BEGIN
				EXEC master..nq_time @mt output
				UPDATE dbo.CC_ManagementGroup
					SET MGServerRepopulationNeeded = 1,
						ModificationTime = @mt
					WHERE LocalMGID = @localmgid
				IF (@@ERROR <> 0 OR @@ROWCOUNT <> 1)
				BEGIN
					RAISERROR('CC_verifyMG(@caller:%s): UPDATE CC_ManagermentGroup failed @localmgid (%d).',
						10,-1, @caller, @localmgid)
				END
			END
	
			SET @rc = -1
		END
	END


	IF EXISTS (SELECT 1 FROM dbo.CC_ViewCCSG_Modtime mt
			WHERE NOT EXISTS (SELECT 1 FROM dbo.CC_MGMember mb
						WHERE mt.VSGID = mb.VSGID
						AND mt.Type = mb.Type))
	BEGIN
		RAISERROR('CC_verifyMG(@caller:%s): some (VSGID,Type) from CC_ViewCCSG_Modtime does not exist in CC_MGMember.',
			10,-1, @caller)
		SET @rc = -1
	END


IF @checkCC_SGServerObject = 1
BEGIN
	
	IF EXISTS (SELECT 1 FROM dbo.CC_SGServerObject sso, dbo.ViewServerObject vso
			WHERE sso.SGObjID = vso.SrvObjID
			AND sso.Status & 0x08000000 = 0
			AND vso.Status & 0x08000000 = 0
			AND NOT EXISTS (SELECT 1 FROM dbo.ViewServerObject vso2
						WHERE sso.SrvObjID = vso2.SrvObjID
						AND vso.ViewID = vso2.ViewID
						AND vso2.Status & 0x08000000 = 0))
	BEGIN
		RAISERROR('CC_verifyMG(@caller:%s): Some servers from CC_SGServerObject does not exist in ViewServerObject. Perhaps, Operator Console has removed some server objects. Inconsistency would be fixed automatically.',
			10,-1, @caller)
		SELECT * FROM dbo.CC_SGServerObject sso, dbo.ViewServerObject vso
			WHERE sso.SGObjID = vso.SrvObjID
			AND sso.Status & 0x08000000 = 0
			AND vso.Status & 0x08000000 = 0
			AND NOT EXISTS (SELECT 1 FROM dbo.ViewServerObject vso2
						WHERE sso.SrvObjID = vso2.SrvObjID
						AND vso.ViewID = vso2.ViewID
						AND vso2.Status & 0x08000000 = 0)
		SET @rc = -1
	END
	
	IF EXISTS (SELECT 1 FROM dbo.CC_SGServerObject sso, dbo.CC_MGMember mb
			WHERE sso.SGObjID = mb.VSGID
			AND mb.Type = 1
			AND sso.Status & 0x08000000 = 0
			AND NOT EXISTS (SELECT 1 FROM dbo.CC_MGServer ms
						WHERE ms.SrvObjID = ms.SrvObjID
						AND mb.LocalMGID = ms.LocalMGID))
	BEGIN
		IF (@caller <> 'CC_UpdateMGServerMembership4one') 
		BEGIN
			RAISERROR('CC_verifyMG(@caller:%s): some servers from CC_SGServerObject does not exist in CC_MGServer.',
				10,-1, @caller)
			SELECT * FROM dbo.CC_SGServerObject sso, dbo.CC_MGMember mb
				WHERE sso.SGObjID = mb.VSGID
				AND mb.Type = 1
				AND sso.Status & 0x08000000 = 0
				AND NOT EXISTS (SELECT 1 FROM dbo.CC_MGServer ms
							WHERE ms.SrvObjID = ms.SrvObjID
							AND mb.LocalMGID = ms.LocalMGID)
			SET @rc = -1
		END
	END
END

IF (@rc <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RETURN @rc
END

exec master..nqp_sp_done @pidx, @stime
RETURN @rc


GO


