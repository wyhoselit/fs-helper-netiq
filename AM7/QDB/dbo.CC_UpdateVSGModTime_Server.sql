IF OBJECT_ID ( 'dbo.CC_UpdateVSGModTime_Server', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_UpdateVSGModTime_Server]
GO




CREATE PROCEDURE [dbo].[CC_UpdateVSGModTime_Server]
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_UpdateVSGModTime_Server: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @stime	int, @pidx int
DECLARE @rc	int
DECLARE @lastrefreshtime	int
exec master..nqp_sp_try 'CC_UpdateVSGModTime_Server', @pidx output, @stime output

DECLARE @ASSERT int
SET @ASSERT = 1
DECLARE @myerror int
DECLARE @myrowcount1 int
DECLARE @myrowcount2 int
DECLARE @mt	int
EXEC master..nq_time @mt output

SELECT @lastrefreshtime = VSGModTimeLastRefreshTime_Server
	FROM dbo.CC_RefreshTime
IF (@@ERROR <> 0)
BEGIN
	
	SET @rc = -1
	GOTO ERROROUT
END


CREATE TABLE #vsgmodtime (
	VSGID int NOT NULL, 
	Type int NOT NULL, 
	ModificationTime int NOT NULL,
	
)
IF (@@ERROR <> 0)
BEGIN
	
	SET @rc = -1
	GOTO ERROROUT
END

INSERT INTO #vsgmodtime
	SELECT VSGID, Type, MAX(o.ModificationTime)
	FROM dbo.CC_ViewCCSG_Modtime m (NOLOCK), dbo.ViewServerObject vso (NOLOCK), 
		dbo.Object o (NOLOCK) 
	WHERE o.ModificationTime > @lastrefreshtime
	AND m.VSGID = vso.ViewID
	AND m.Type = 0 

	AND vso.MachObjID = o.ObjID 
	AND vso.MachObjID IS NOT NULL 
	
	AND o.Status   & 0x08000000 = 0
	AND vso.Status & 0x08000000 = 0
	GROUP BY VSGID, Type
IF (@@ERROR <> 0)
BEGIN
	
	SET @rc = -1
	GOTO ERROROUT
END







INSERT INTO #vsgmodtime
	SELECT VSGID, Type, MAX(o.ModificationTime)
	FROM dbo.CC_ViewCCSG_Modtime m (NOLOCK), dbo.CC_SGServerObject sso (NOLOCK), 
		dbo.Object o (NOLOCK) 
	WHERE o.ModificationTime > @lastrefreshtime
	AND m.VSGID = sso.SGObjID
	AND m.Type = 1 
	
	AND sso.MachObjID = o.ObjID		
	AND sso.MachObjID IS NOT NULL 
	
	AND o.Status   & 0x08000000 = 0
	AND sso.Status & 0x08000000 = 0
	GROUP BY VSGID, Type
IF (@@ERROR <> 0)
BEGIN
	
	SET @rc = -1
	GOTO ERROROUT
END



UPDATE dbo.CC_ViewCCSG_Modtime
	SET ModificationTime_Server = ModificationTime
	FROM dbo.CC_ViewCCSG_Modtime v, #vsgmodtime t
	WHERE v.VSGID = t.VSGID
	AND v.Type = t.Type
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_UpdateVSGModTime_Server: Failed to UPDATE dbo.CC_ViewCCSG_Modtime', 10,-1)
	SET @rc = -1
	GOTO ERROROUT
END


IF NOT EXISTS(SELECT 1 FROM dbo.CC_ViewCCSG_Modtime WHERE ModificationTime_Server = 0)
BEGIN
	GOTO OKOUT
END

CREATE TABLE #vsgmodtime2 (VSGID int, Type int, ModificationTime int)
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_UpdateVSGModTime_Server: Failed to CREATE TABLE #modtimes', 10,-1)
	SET @rc = -1
	GOTO ERROROUT
END

INSERT into #vsgmodtime2
	SELECT m.VSGID, m.Type, MAX(o.ModificationTime)
	FROM dbo.CC_ViewCCSG_Modtime m (NOLOCK), dbo.ViewServerObject vso (NOLOCK), 
		dbo.Object o (NOLOCK)
	WHERE m.ModificationTime_Server = 0
	AND m.VSGID = vso.ViewID
	AND m.Type = 0 
	
	AND vso.MachObjID = o.ObjID		
	AND vso.MachObjID IS NOT NULL 
	
	AND o.Status   & 0x08000000 = 0
	AND vso.Status & 0x08000000 = 0
	GROUP BY m.VSGID, m.Type
SELECT @myerror = @@ERROR, @myrowcount2 = @@ROWCOUNT
IF (@myerror <> 0)
BEGIN
	RAISERROR('CC_UpdateVSGModTime_Server: Failed to INSERT into #modtimes 2 @myerror(%d)', 10,-1, @myerror)
	SET @rc = -1
	GOTO ERROROUT
END

IF (@ASSERT = 1 AND @myrowcount1+@myrowcount2 <=0)
BEGIN
	RAISERROR('CC_UpdateVSGModTime_Server: @myrowcount1(%d)+@myrowcount2(%d) <=0 ...', 10,-1, @myrowcount1, @myrowcount2)
	SET @rc = -1
	GOTO ERROROUT
END



INSERT into #vsgmodtime2
	SELECT m.VSGID, m.Type, MAX(o.ModificationTime)
	FROM dbo.CC_ViewCCSG_Modtime m (NOLOCK), dbo.CC_SGServerObject sso (NOLOCK), 
		dbo.Object o (NOLOCK)
	WHERE m.ModificationTime_Server = 0
	AND m.VSGID = sso.SGObjID
	AND m.Type = 1 
	
	AND sso.MachObjID = o.ObjID	
	
	AND o.Status   & 0x08000000 = 0
	AND sso.Status & 0x08000000 = 0
	GROUP BY m.VSGID, m.Type
SELECT @myerror = @@ERROR, @myrowcount1 = @@ROWCOUNT
IF (@myerror <> 0)
BEGIN
	RAISERROR('CC_UpdateVSGModTime_Server: Failed to INSERT into #modtimes 1 @myerror(%d)', 10,-1, @myerror)
	SET @rc = -1
	GOTO ERROROUT
END


UPDATE dbo.CC_ViewCCSG_Modtime
	SET ModificationTime_Server = ModificationTime
	FROM dbo.CC_ViewCCSG_Modtime v, #vsgmodtime2 t
	WHERE v.VSGID = t.VSGID
	AND v.Type = t.Type
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_UpdateVSGModTime_Server: Failed to UPDATE dbo.CC_ViewCCSG_Modtime 2', 10,-1)
	SET @rc = -1
	GOTO ERROROUT
END




GOTO OKOUT

ERROROUT:
exec master..nqp_sp_error @pidx
RETURN @rc

OKOUT:

UPdATE dbo.CC_RefreshTime
	SET VSGModTimeLastRefreshTime_Server = @mt
IF (@@ERROR <> 0)
BEGIN
	
	SET @rc = -1
	GOTO ERROROUT
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


