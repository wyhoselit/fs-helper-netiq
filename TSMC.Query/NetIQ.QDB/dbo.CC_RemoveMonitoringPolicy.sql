IF OBJECT_ID ( 'dbo.CC_RemoveMonitoringPolicy', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_RemoveMonitoringPolicy]
GO







CREATE PROCEDURE [dbo].[CC_RemoveMonitoringPolicy]
    @mgguid uniqueidentifier,
    @ksgname varchar(256),
    @mustbethere int = 1
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_RemoveMonitoringPolicy: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_RemoveMonitoringPolicy', @pidx output, @stime output

DECLARE @mgguidstr varchar(36)
DECLARE @rc int
DECLARE @ASSERT int
DECLARE @myrowcount int
DECLARE @myerror int
DECLARE @localmgid int
SET @localmgid = -1


SELECT @localmgid = LocalMGID FROM dbo.CC_ManagementGroup WHERE MGGUID = @mgguid
SELECT @myrowcount = @@ROWCOUNT, @myerror = @@ERROR
IF (@localmgid < 1 OR @myerror <> 0)
BEGIN
	IF @mustbethere = 1  
	BEGIN
		SET @mgguidstr = cast(@mgguid AS varchar(36))
		RAISERROR('CC_RemoveMonitoringPolicy: failed to find @localmgid for MGGUID %s',
		18,-1,@mgguidstr)
		SET @rc = -1
		GOTO ERROROUT
	END
	ELSE Set @rc = 0
		GOTO OKOUT
END
IF (@myrowcount <> 1)
BEGIN
	SET @mgguidstr = cast(@mgguid AS varchar(36))
	RAISERROR('CC_RemoveMonitoringPolicy: failed to uniquely find LocalMGID for MGGUID(%s)',
		18,-1, @mgguidstr)
	SET @rc = -1
	GOTO ERROROUT
END
DECLARE @count int
SET @count = 0
SELECT @count = COUNT(*) FROM dbo.VirtualKS WHERE Name = @ksgname
IF (@@ERROR <> 0 OR @count <> 1)
BEGIN
	RAISERROR('CC_RemoveMonitoringPolicy: The number (%d) of VirtualKS with @ksgname(%s) is not 1.',
		18,-1, @count, @ksgname)
	SET @rc = -1
	GOTO ERROROUT
END
SELECT @count = COUNT(*) FROM dbo.CC_MonitoringPolicy
	WHERE LocalMGID = @localmgid
	AND KSGName = @ksgname
	AND IsDeleted = 0
IF (@@ERROR <> 0 OR @count > 1)
BEGIN
	SET @mgguidstr = cast(@mgguid AS varchar(36))
	RAISERROR('CC_RemoveMonitoringPolicy: Failed to SELECT @count = COUNT(*) FROM dbo.CC_MonitoringPolicy for CC MP (%s, %s, 0).',
		18,-1, @mgguidstr, @ksgname)
	SET @rc = -1
	GOTO ERROROUT
END


IF (@count <> 1) 
BEGIN
    IF @mustbethere = 1  
    BEGIN
	    SET @mgguidstr = cast(@mgguid AS varchar(36))
	    RAISERROR('CC_RemoveMonitoringPolicy: CC MP (%s, %s) may have been deleted already.',
		    10,-1, @mgguidstr, @ksgname)	
    END
    SET @rc = 0
    GOTO OKOUT
END




SELECT @count = COUNT(*) FROM dbo.CC_MonitoringPolicy
	WHERE LocalMGID = @localmgid
	AND KSGName = @ksgname
	AND IsDeleted = 1
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_RemoveMonitoringPolicy: failed to SELECT @count = COUNT(*) FROM dbo.CC_MonitoringPolicy 2 @localmgid = %d, @ksgname = %s, @count = %d.',
		18,-1, @localmgid, @ksgname, @count)
	SET @rc = -1
	GOTO ERROROUT

END
ELSE IF (@count = 1)
BEGIN
	SET @mgguidstr = cast(@mgguid AS varchar(36))
	RAISERROR('CC_RemoveMonitoringPolicy: CC MP (%s, %s) may have been deleted already.',
		10,-1, @mgguidstr, @ksgname)
	SET @rc = 0
	GOTO OKOUT
END


UPDATE dbo.CC_MonitoringPolicy
	SET IsDeleted = 1
	WHERE LocalMGID = @localmgid
	AND KSGName = @ksgname
SELECT @myrowcount = @@ROWCOUNT, @myerror = @@ERROR
IF (@myerror <> 0)
BEGIN
	RAISERROR('CC_RemoveMonitoringPolicy: failed to UPDATE dbo.CC_MonitoringPolicy @localmgid = %d, @ksgname = %s.',
		18,-1, @localmgid, @ksgname)
	SET @rc = -1
	GOTO ERROROUT
END
IF (@myrowcount <> 1 OR @myrowcount IS NULL)
BEGIN
	RAISERROR('CC_RemoveMonitoringPolicy: @@ROWCOUNT(%d) is not 1 for UPDATE dbo.CC_MonitoringPolicy @localmgid = %d, @ksgname = %s.',
		18,-1, @myrowcount, @localmgid, @ksgname)
	SET @rc = -1
	GOTO ERROROUT
END

OKOUT:
exec master..nqp_sp_done @pidx, @stime
RETURN 0

ERROROUT:
exec master..nqp_sp_error @pidx
RETURN @rc


GO


