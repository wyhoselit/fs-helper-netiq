IF OBJECT_ID ( 'dbo.CC_PopulateMemberServerToTempTablesrvobjid', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_PopulateMemberServerToTempTablesrvobjid]
GO


CREATE PROCEDURE [dbo].[CC_PopulateMemberServerToTempTablesrvobjid] @vsgid int, @type int, @refresh int = 0
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_PopulateMemberServerToTempTablesrvobjid: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @mt int, @stime int, @pidx int
EXEC master..nq_time @mt output
exec master..nqp_sp_try 'CC_PopulateMemberServerToTempTablesrvobjid', @pidx output,
	@stime output
DECLARE @ASSERT int
SET @ASSERT = 1
DECLARE @rc int
SET @rc = -1
DECLARE @srvgrpobjid int

IF (@ASSERT = 1)
BEGIN
	IF object_id('tempdb.[dbo].[#srvobjid]') IS NULL
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('CC_PopulateMemberServerToTempTablesrvobjid: #srvobjid should be created first.',
			18,-1)
		RETURN -1
	END
END

IF (@type = 0)
BEGIN
	INSERT INTO #srvobjid
		SELECT SrvObjID, MachObjID FROM dbo.ViewServerObject
		WHERE ViewID = @vsgid
		AND MachObjID IS NOT NULL
		AND Status & 0x08000000 = 0
		AND NOT EXISTS (SELECT 1 FROM #srvobjid s2 WHERE SrvObjID = s2.ObjID)
	IF (@@ERROR <> 0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('CC_PopulateMemberServerToTempTablesrvobjid: Failed to INSERTO INTO #srvobjid with @vsgid(%D) @type(%d).',
			18,-1, @vsgid, @type)
		RETURN -1
	END
END
ELSE  
BEGIN
    IF @refresh = 1
    BEGIN
        exec @rc = dbo.CC_Populate_CC_SGServerObject @vsgid
        IF (@@ERROR <> 0 OR @rc is NULL OR @rc <> 0)
        BEGIN
            exec master..nqp_sp_error @pidx
            RAISERROR('CC_PopulateMemberServerToTempTablesrvobjid: Failed in CC_Populate_CC_SGServerObject with @vsgid(%D) @type(%d).',
                18,-1, @vsgid, @type)
            RETURN -1
        END
    END

    INSERT INTO #srvobjid
        SELECT SrvObjID, MachObjID FROM dbo.CC_SGServerObject
        WHERE SGObjID = @vsgid
        AND Status & 0x08000000 = 0
        AND NOT EXISTS (SELECT 1 FROM #srvobjid s2 WHERE SrvObjID = s2.ObjID)
    IF (@@ERROR <> 0)
    BEGIN
        exec master..nqp_sp_error @pidx
        RAISERROR('CC_PopulateMemberServerToTempTablesrvobjid: Failed to INSERTO INTO #srvobjid with @vsgid(%D) @type(%d).',
            18,-1, @vsgid, @type)
        RETURN -1
    END
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


