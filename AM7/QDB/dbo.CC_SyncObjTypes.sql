IF OBJECT_ID ( 'dbo.CC_SyncObjTypes', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_SyncObjTypes]
GO


CREATE PROCEDURE [dbo].[CC_SyncObjTypes] @mgguid uniqueidentifier, @retrievalmode_p int = 3
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_SyncObjTypes: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @mt int, @stime int, @pidx int
EXEC master..nq_time @mt output
exec master..nqp_sp_try 'CC_SyncObjTypes', @pidx output, @stime output

DECLARE @rc int
DECLARE @cachemanagerid int
DECLARE @modificationtime int
DECLARE @localmgid int
DECLARE @fudgetime int
SET @fudgetime = 5
DECLARE @myerror int
DECLARe @myrowcount int
DECLARE @mytime datetime
DECLARE @ASSERT int
SET @ASSERT = 1

SET @modificationtime = 0
SET @rc = 0
SET @cachemanagerid = 0
SET @localmgid = -1
DECLARE @mgguidstr varchar(36)

IF (@retrievalmode_p = 1 OR @retrievalmode_p = 2)
BEGIN
	exec master..nqp_sp_error @pidx
	SET @mgguidstr = cast(@mgguid AS varchar(36))
	RAISERROR('CC_SyncObjTypes: @retrievalmode (%d) should not be 1 or 2, for MGGUID %s.',
		18,-1, @retrievalmode_p, @mgguidstr)
	RETURN -1
END

SELECT @localmgid = LocalMGID
	FROM dbo.CC_ManagementGroup WHERE MGGUID = @mgguid
IF (@localmgid < 1 OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	SET @mgguidstr = cast(@mgguid AS varchar(36))
	RAISERROR('CC_SyncObjTypes: failed to find @localmgid (%d) for MGGUID %s.',
		18,-1, @localmgid, @mgguidstr)
	RETURN -1
END

DECLARE @datasourcename VARCHAR(255)
SELECT @datasourcename = ValueStr FROM dbo.CC_Parameter WHERE ParamName = 'DataSourceName'
IF (@datasourcename IS NULL OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncObjTypes: failed to find @datasourcename.',
		18,-1)
	RETURN -1
END

SELECT DISTINCT @mgguid As ManagementGroupID, @datasourcename, t.[Name] As TypeName, NULL As SyncTime
	FROM dbo.CC_MGServer s, dbo.Object o,dbo.ObjectType t
	WHERE s.LocalMGID = @localmgid
	AND s.SrvObjID = o.RootSrvObjID
	AND o.TypeID = t.TypeID
	AND o.Status & 0x08000000 = 0
SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
IF (@myerror <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncObjTypes: failed to SELECT TypeName.',
		18,-1)
	RETURN -1
END

BEGIN TRANSACTION
IF (@ASSERT = 1)
BEGIN
	SET @mytime = getdate()
	INSERT INTO dbo.CC_FetchTrace (InsertTime, ModificationTime, Name, Status)
		VALUES( @mytime, 0,
			'ObjType: rows='+cast(@myrowcount as nvarchar(4))+
				'localmgid='+cast(@localmgid as nvarchar(10)), 
			0)
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_SyncObjTypes: Fail to INSERT INTO dbo.CC_FetchTrace (ObjType) for cache manager %d, @localmgid %d.',
			10,-1, @cachemanagerid,@localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END

END

UPDATE dbo.CC_CMMGLastRetrievalTime_ObjType
 	SET	FullRetrievalRequired_ObjType = 0,
		LastRetrievalTime_ObjType = @mt
	WHERE CacheManagerID = @cachemanagerid
	AND LocalMGID = @localmgid
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_SyncObjTypes: Fail to UPDATE LastRetrievalTime_ObjType.FullRetrievalRequired_ObjType for CMID %d, @localmgid %d',
		18,-1, @cachemanagerid, @localmgid)
	SET @rc = -1
	GOTO ERROROUT

END


GOTO OKOUT


ERROROUT:
ROLLBACK TRANSACTION
exec master..nqp_sp_error @pidx
RETURN @rc

OKOUT:


COMMIT TRANSACTION
exec master..nqp_sp_done @pidx, @stime
RETURN @rc 


GO


