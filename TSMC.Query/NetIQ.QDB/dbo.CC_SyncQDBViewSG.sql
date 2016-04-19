IF OBJECT_ID ( 'dbo.CC_SyncQDBViewSG', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_SyncQDBViewSG]
GO




CREATE PROCEDURE [dbo].[CC_SyncQDBViewSG] @retrievalmode_p int = 3
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @mt int, @stime int, @pidx int
EXEC master..nq_time @mt output
exec master..nqp_sp_try 'CC_SyncQDBViewSG', @pidx output, @stime output

DECLARE @rc int
DECLARE @cachemanagerid int
DECLARE @lastretrievaltime int
DECLARE @modificationtime int
DECLARE @objid int, @objname varchar(40), @typeid int

SET @modificationtime = 0
SET @rc = -1
SET @cachemanagerid = 0
SET @lastretrievaltime = -1

DECLARE @retrievalmode int
SET @retrievalmode = 0

EXEC @rc = dbo.CC_SyncQDBViewSGMode @retrievalmode output
IF (@rc <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncQDBViewSG: failed to find @retrievalmode',
		18,-1)
	RETURN -1
END
IF (@retrievalmode_p = 2 OR @retrievalmode_p = 1)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncQDBViewSG: @retrievalmode_p (%d) parameter cannot be 1 or 2',
		18,-1, @retrievalmode_p)
	RETURN -1
END

DECLARE @datasourcename VARCHAR(255)
SELECT @datasourcename = ValueStr FROM dbo.CC_Parameter WHERE ParamName = 'DataSourceName'
IF (@datasourcename IS NULL OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncQDBViewSG: failed to find @datasourcename.',
		18,-1)
	RETURN -1
END

SELECT @datasourcename AS DataSourceName, VSGID, Type, VSGName, Path, ModificationTime
	FROM dbo.CC_fntViewSGPath()
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_SyncQDBViewSG: Fail to SELECT from ViewSGPath() for cache manager %d',
		18,-1, @cachemanagerid)
	SET @rc = -1
	GOTO ERROROUT
END

UPDATE dbo.CC_CMLastModFetchTime
 	SET LastRetrievalTime = @mt-5 
	WHERE CacheManagerID = @cachemanagerid
	AND TableName = 'ViewServerObject'
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_SyncQDBViewSG: Fail to UPDATE LastRetrievalTime for CMID %d.',
		18,-1, @cachemanagerid)
	SET @rc = -1
	GOTO ERROROUT
END

SET @rc = 0
GOTO OKOUT

ERROROUT:
exec master..nqp_sp_error @pidx
RETURN @rc

OKOUT:
exec master..nqp_sp_done @pidx, @stime
RETURN @rc 


GO


