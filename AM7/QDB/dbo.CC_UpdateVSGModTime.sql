IF OBJECT_ID ( 'dbo.CC_UpdateVSGModTime', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_UpdateVSGModTime]
GO




CREATE PROCEDURE [dbo].[CC_UpdateVSGModTime]
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_UpdateVSGModTime: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @stime	int, @pidx int

DECLARE @rc 	int
DECLARE @myrowcount int
DECLARE @myerror    int
DECLARE @delaytime varchar(16)
SET @delaytime = '000:00:15'
DECLARE @ASSERT int
SET @ASSERT = 1 





IF NOT EXISTS (SELECT 1 FROM dbo.CC_RefreshTime)
BEGIN
	INSERT INTO dbo.CC_RefreshTime (ServerMembershipLastRefreshTime, VSGModTimeLastRefreshTime_Server, VSGModTimeLastRefreshTime_Event, VSGModTimeLastRefreshTime_Job) VALUES(0,0,0,0)
	IF (@@ERROR <> 0)
	BEGIN
		
		SET @rc = -1
		GOTO ERROROUT
	END
END

CONT:








exec @rc = dbo.CC_Populate_CC_SGServerObject 0 
IF (@@ERROR <> 0 OR @rc <> 0 OR @rc IS NULL)
BEGIN
	IF (@rc IS NULL) SET @rc = -1
	GOTO ERROROUT
END






INSERT INTO dbo.CC_ViewCCSG_Modtime 
	SELECT DISTINCT VSGID, Type, 0,0,0,0 
	FROM dbo.CC_MGMember mb
	WHERE NOT EXISTS (SELECT 1 FROM dbo.CC_ViewCCSG_Modtime mt
		WHERE mt.VSGID = mb.VSGID
		AND   mt.Type  = mb.Type)
select @myerror = @@ERROR, @myrowcount = @@ROWCOUNT

IF (@myerror <> 0)
BEGIN
	RAISERROR('CC_UpdateVSGModTime: failed to insert to CC_ViewCCSG_Modtime',18,-1)
	SET @rc = -1
	GOTO ERROROUT
END

IF (@ASSERT = 1 and @@rowcount <> 0)
BEGIN
	RAISERROR('CC_UpdateVSGModTime: %d extra rows inserted to CC_ViewCCSG_Modtime',18,-1, @myrowcount)
	SET @rc = -1
	GOTO ERROROUT
END




exec @rc = dbo.CC_UpdateVSGModTime_Server 
IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
BEGIN
	IF (@rc IS NULL) SET @rc = -1
	
END

exec @rc = dbo.CC_UpdateVSGModTime_Event
IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
BEGIN
	IF (@rc IS NULL) SET @rc = -1
	
END

exec @rc = dbo.CC_UpdateVSGModTime_Job
IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
BEGIN
	IF (@rc IS NULL) SET @rc = -1
	GOTO ERROROUT
END

OKOUT:


WAITFOR DELAY @delaytime
GOTO CONT

ERROROUT:
RETURN @rc


GO


