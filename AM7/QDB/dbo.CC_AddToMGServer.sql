IF OBJECT_ID ( 'dbo.CC_AddToMGServer', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_AddToMGServer]
GO













CREATE PROCEDURE [dbo].[CC_AddToMGServer] @localmgid int, @vsgid int, @type int
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_AddToMGServer: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @mt int, @stime int, @pidx int
EXEC master..nq_time @mt output
exec master..nqp_sp_try 'CC_AddToMGServer', @pidx output, @stime output
DECLARE @ASSERT int
SET @ASSERT = 1
DECLARE @rc int
SET @rc = -1
DECLARE @cachemanagerid int
SET @cachemanagerid = 0
DECLARE @srvgrpobjid int
SET @srvgrpobjid = 0



	IF (@localmgid = -1 OR @localmgid IS NULL)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('CC_AddToMGServer: @localmgid (%d) is invalid.',
			18,-1, @localmgid)
		RETURN -1
	END
	IF NOT EXISTS (SELECT 1 FROM dbo.CC_ManagementGroup WHERE @localmgid = LocalMGID)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('CC_AddToMGServer: failed to find CC_ManagementGroup %d',
			18,-1,@localmgid)
		RETURN -1
	END



CREATE TABLE #srvobjid (ObjID int NOT NULL UNIQUE, RootMachineObjID int NOT NULL)
IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_AddToMGServer: Failed to create temp table #srvobjid.', 18,-1)
	RETURN -1
END

EXEC @rc = dbo.CC_PopulateMemberServerToTempTablesrvobjid @vsgid, @type
IF (@rc <> 0 OR @@ERROR <> 0)
BEGIN
	IF (@rc IS NULL)
	BEGIN
		SET @rc = -1
	END
	exec master..nqp_sp_error @pidx
	RETURN @rc
END

IF NOT EXISTS (SELECT 1 FROM #srvobjid)
BEGIN
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
END

BEGIN TRANSACTION

EXEC master..nq_time @mt output
INSERT INTO dbo.CC_MGServer
	SELECT @localmgid, t.ObjID, t.RootMachineObjID, @mt, 0, 0
	FROM #srvobjid t
	WHERE NOT EXISTS (SELECT 1 FROM dbo.CC_MGServer s
		WHERE t.ObjID = s.SrvObjID AND s.LocalMGID = @localmgid)
		
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_AddToMGServer: INSERT to MGServer failed (%d, %d, %d)',
		18,-1, @localmgid, @vsgid, @type)
	SET @rc = -1
	GOTO ERROROUT
END








	
	IF NOT EXISTS (SELECT 1 FROM dbo.CC_ViewCCSG_Modtime WHERE VSGID = @vsgid AND Type = @type)
	BEGIN
		INSERT INTO dbo.CC_ViewCCSG_Modtime (VSGID, Type,
			ModificationTime_Server, ModificationTime_Event,
			ModificationTime_Job)
			VALUES (@vsgid, @type, 0,0,0)
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('CC_AddToMGServer: INSERT to CC_ViewCCSG_Modtime failed (%d, %d, %d)',
				18,-1, @localmgid, @vsgid, @type)
			SET @rc = -1
			GOTO ERROROUT
		END
	END



IF NOT EXISTS (SELECT 1 FROM dbo.CC_CMMGLastRetrievalTime_Server WHERE LocalMGID = @localmgid)
BEGIN
	RAISERROR('CC_AddToMGServer: No entry in CC_CMMGLastRetrievalTime_Server for @localmgid (%d)',
		18,-1, @localmgid)
	SET @rc = -1
	GOTO ERROROUT
END







OKOUT:

EXEC @rc = dbo.CC_UpholdSrvEventObjCount
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_AddToMGServer: Fail in dbo.CC_UpholdSrvEventObjCount.',
		18,-1)
	GOTO ERROROUT
END

IF (@ASSERT = 1)
BEGIN
        EXEC @rc = dbo.CC_verifyMG 'CC_AddToMGServer'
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


