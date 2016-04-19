IF OBJECT_ID ( 'dbo.CC_SyncObjectName', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_SyncObjectName]
GO

CREATE PROCEDURE dbo.CC_SyncObjectName @retrievalmode_p int = 1
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_SyncObjectContent: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @mt int, @stime int, @pidx int
EXEC master..nq_time @mt output
exec master..nqp_sp_try 'CC_SyncObjectContent', @pidx output, @stime output

DECLARE @rc int
DECLARE @cachemanagerid int
DECLARE @lastretrievaltime int
DECLARE @modificationtime int
DECLARE @objid int, @objname varchar(40), @typeid int
DECLARE @ASSERT int
SET @ASSERT = 1 

SET @modificationtime = 0
SET @rc = -1
SET @cachemanagerid = 0
SET @lastretrievaltime = -1

DECLARE @retrievalmode int
SET @retrievalmode = 0

Declare @MaxTypeID int
select @MaxTypeID = MAX(TypeID)
from ObjectType

DECLARE @datasourcename VARCHAR(255)
SELECT @datasourcename = ValueStr FROM dbo.CC_Parameter WHERE ParamName = 'DataSourceName'
IF (@datasourcename IS NULL OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncObjectName: failed to find @datasourcename.',
		18,-1)
	RETURN -1
END

SELECT @lastretrievaltime = LastRetrievalTime 
	FROM dbo.CC_CMLastModFetchTime
	WHERE CacheManagerID = @cachemanagerid
	AND TableName = 'ObjectContent'
IF (@@ERROR <> 0 OR @lastretrievaltime < 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_SyncObjectName: Failed to fetch last retrieval time for cache manager %d',
		18,-1, @cachemanagerid)
	RETURN -1
END

BEGIN TRANSACTION

SET @rc = 0

IF (@retrievalmode_p = 0 OR @retrievalmode_p = 3)
BEGIN
	
	Select OT.Name As ObjectTypeName, O.[Name] As ObjectName 
	From Object As O Join ObjectType As OT On O.TypeID = OT.TypeID
	where (O.Status & 0x08000000) = 0

	GOTO OKOUT
END

ELSE 
BEGIN
	
	
	
	Select OT.Name As ObjectTypeName, O.[Name] As ObjectName 
	From Object As O Join ObjectType As OT On O.TypeID = OT.TypeID
	Where (O.DiscoveryTime > @lastretrievaltime) And (O.Status & 0x08000000) = 0

	GOTO OKOUT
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


