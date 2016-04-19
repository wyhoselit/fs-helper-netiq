IF OBJECT_ID ( 'dbo.CC_FetchObjTypeByManagementGroupID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_FetchObjTypeByManagementGroupID]
GO


CREATE PROCEDURE [dbo].[CC_FetchObjTypeByManagementGroupID] 
	@mgguid uniqueidentifier, 
	
	@rootmachineobjidlist varchar(3500) = NULL
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @mgguidstr varchar(36)
IF (LEN(@rootmachineobjidlist) < 3)
BEGIN
	SET @mgguidstr = cast(@mgguid as varchar(36))
	RAISERROR('CC_FetchObjTypeByManagementGroupID: @rootmachineobjidlist(%s) should contain at least 1 id, MGID(%s)',
		18,-1, @rootmachineobjidlist, @mgguidstr)
	RETURN -1
END
	
	IF (LEN(@rootmachineobjidlist) <> NULL AND LEN(@rootmachineobjidlist) <> 0)
	BEGIN
		IF (CHARINDEX('(',@rootmachineobjidlist) <> 1)
		BEGIN
			SET @mgguidstr = cast(@mgguid as varchar(36))
			RAISERROR('CC_FetchObjTypeByManagementGroupID: @rootmachineobjidlist(%s) should start with "(", MGID(%s)',
				18,-1, @rootmachineobjidlist, @mgguidstr)
			RETURN -1
		END
		IF CHARINDEX(')',@rootmachineobjidlist) <> LEN(@rootmachineobjidlist)
		BEGIN
			SET @mgguidstr = cast(@mgguid as varchar(36))
			RAISERROR('CC_FetchObjTypeByManagementGroupID: @rootmachineobjidlist(%s) should end with ")", MGID(%s)',
				18,-1, @rootmachineobjidlist, @mgguidstr)
			RETURN -1
		END
	END
	
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_FetchObjTypeByManagementGroupID', @pidx output, @stime output
DECLARE @localmgid int
	DECLARE @rc int
	
SET @localmgid = -1


IF NOT EXISTS (SELECT 1 FROM dbo.CC_ManagementGroup WHERE MGGUID = @mgguid)
BEGIN
	exec master..nqp_sp_error @pidx
	SET @mgguidstr = cast(@mgguid as varchar(36))
	RAISERROR('CC_FetchObjTypeByManagementGroupID: failed to find MGID(%s)',18,-1, @mgguidstr)
	RETURN -1
END

SELECT @localmgid = LocalMGID FROM dbo.CC_ManagementGroup WHERE MGGUID = @mgguid
IF (@localmgid < 1 OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	SET @mgguidstr = cast(@mgguid AS varchar(36))
	RAISERROR('CC_FetchObjTypeByManagementGroupID: failed to find @localmgid for MGGUID %s',
		18,-1,@mgguidstr)
	RETURN -1
END
	SET @rc = 0

	IF (LEN(@rootmachineobjidlist) IS NULL OR LEN(@rootmachineobjidlist) = 0)
	BEGIN
		SELECT DISTINCT t.[Name] As 'TypeName'
		FROM dbo.CC_MGServer s, dbo.Object o,dbo.ObjectType t
		WHERE s.LocalMGID = @localmgid
		AND s.SrvObjID = o.RootSrvObjID
		AND o.TypeID = t.TypeID
		AND o.Status & 0x08000000 = 0
	END
	ELSE
	BEGIN
		DECLARE @nquery NVARCHAR(4000)
		SET @nquery = 'SELECT DISTINCT t.Name As [TypeName] ' +
			'FROM dbo.CC_MGServer s, dbo.Object o, dbo.ObjectType t ' +
			'WHERE s.LocalMGID = @localmgid ' +
			'AND o.TypeID = t.TypeID ' +
			'AND s.SrvObjID = o.RootSrvObjID ' +
			'AND o.RootMachineObjID in ' + @rootmachineobjidlist +
			'AND o.Status & 0x08000000 = 0 '
		EXEC @rc = sp_executesql @nquery, N'@localmgid int', @localmgid
	END
	IF (@@ERROR <> 0 OR @rc <> 0 OR @rc IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_FetchObjTypeByManagementGroupID: failed to SELECT DISTINCT t.TypeID, t.Name for LocalMGID %d.',
		18,-1,@localmgid)
	RETURN -1
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


