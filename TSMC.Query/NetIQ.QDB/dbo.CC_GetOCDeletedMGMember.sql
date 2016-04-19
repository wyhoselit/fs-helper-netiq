IF OBJECT_ID ( 'dbo.CC_GetOCDeletedMGMember', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_GetOCDeletedMGMember]
GO


CREATE PROCEDURE [dbo].[CC_GetOCDeletedMGMember] @cachemanagerid int = 0
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_GetOCDeletedMGMember', @pidx output, @stime output

DECLARE @lastretrievaltime int
DECLARE @modificationtime int
DECLARE @fullretrievalrequired int
DECLARE @rc int
DECLARE @mt int
DECLARE @datasourcename VARCHAR(255)
DECLARE @ASSERT int
DECLARE @mytime datetime
SET @ASSERT = 1 
SET @lastretrievaltime = -1
SET @rc = -1

SELECT @datasourcename = ValueStr FROM dbo.CC_Parameter WHERE ParamName = 'DataSourceName'
IF (@datasourcename IS NULL OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_GetOCDeletedMGMember: failed to find @datasourcename.',
		18,-1)
	RETURN -1
END

SELECT @lastretrievaltime = LastRetrievalTime, 
	@modificationtime = ModificationTime, 
	@fullretrievalrequired = FullRetrievalRequired
	FROM dbo.CC_CMLastModFetchTime
	WHERE CacheManagerID = @cachemanagerid
	AND TableName = 'CC_OCDeletedMGMember'
IF (@@ERROR <> 0 OR @lastretrievaltime < 0 OR @@ROWCOUNT <> 1)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_GetOCDeletedMGMember: Failed to fetch last retrieval time for cache manager %d.',
		18,-1, @cachemanagerid)
	RETURN -1
END

IF (@ASSERT = 1 AND @fullretrievalrequired = 1)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_GetOCDeletedMGMember: @fullretrievalrequired should not be 1 for cache manager %d.',
		18,-1, @cachemanagerid)
	RETURN -1
END
ELSE IF (@modificationtime < @lastretrievaltime)
BEGIN
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
END


BEGIN TRANSACTION
EXEC master..nq_time @mt output
UPDATE dbo.CC_CMLastModFetchTime
 	SET LastRetrievalTime = @mt-5 
	WHERE CacheManagerID = @cachemanagerid
	AND TableName = 'CC_OCDeletedMGMember'
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_GetOCDeletedMGMember: Fail to UPDATE LastRetrievalTime for CMID %d.',
		18,-1, @cachemanagerid)
	SET @rc = -1
	GOTO ERROROUT
END
SET @rc = 0

SELECT mg.MGGUID, VSGID, Type FROM dbo.CC_OCDeletedMGMember o, dbo.CC_ManagementGroup mg
	WHERE o.LocalMGID = mg.LocalMGID 
	AND DeleteTime > @lastretrievaltime
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_GetOCDeletedMGMember: SELECT MGGUID, VSGID, Type FROM dbo.CC_OCDeletedMGMember failed for cache manager %d.',
		18,-1, @cachemanagerid)
	SET @rc = -1
	GOTO ERROROUT
END

IF (@ASSERT = 1 AND EXISTS (SELECT 1
	FROM dbo.CC_OCDeletedMGMember
	WHERE	DeleteTime > @lastretrievaltime))
BEGIN
	SET @mytime = getdate()
	INSERT INTO dbo.CC_FetchTrace (InsertTime, ModificationTime, EventID, JobID, ObjID, Name, Status)
		SELECT  @mytime, @modificationtime, LocalMGID, VSGID, Type, 'CC_OCDeletedMGMember', @cachemanagerid
			FROM dbo.CC_OCDeletedMGMember
			WHERE DeleteTime > @lastretrievaltime 
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_GetOCDeletedMGMember: Fail to INSERT INTO dbo.CC_FetchTrace (1) for cache manager %d.',
			10,-1, @cachemanagerid)
		SET @rc = -1
		GOTO ERROROUT
	END
END

COMMIT TRANSACTION
exec master..nqp_sp_done @pidx, @stime
RETURN @rc 

ERROROUT:
ROLLBACK TRANSACTION
exec master..nqp_sp_error @pidx
RETURN @rc


GO


