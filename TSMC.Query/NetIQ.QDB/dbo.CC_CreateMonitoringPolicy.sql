IF OBJECT_ID ( 'dbo.CC_CreateMonitoringPolicy', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_CreateMonitoringPolicy]
GO







CREATE PROCEDURE [dbo].[CC_CreateMonitoringPolicy] @mgguid uniqueidentifier, @ksgname varchar(256), @numberofretry int = NULL
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_CreateMonitoringPolicy: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_CreateMonitoringPolicy', @pidx output, @stime output

DECLARE @mgguidstr varchar(36)
DECLARE @rc int
DECLARE @ASSERT int
DECLARE @myrowcount int
DECLARE @myerror int
DECLARE @localmgid int
SET @localmgid = -1
SET @rc = 0


SELECT @localmgid = LocalMGID FROM dbo.CC_ManagementGroup WHERE MGGUID = @mgguid
SELECT @myrowcount = @@ROWCOUNT, @myerror = @@ERROR
IF (@localmgid < 1 OR @myerror <> 0)
BEGIN
	IF (@myerror = 0 AND @myrowcount = 0)
	BEGIN
		
		
		exec @rc = dbo.CC_AddManagementGroup @mgguid, 'temp-by CC_CreateMonitoringPolicy', NULL, 0, 0
		IF (@rc <> 0 OR @@ERROR <> 0)
		begin
			SET @mgguidstr = cast(@mgguid AS varchar(36))
			RAISERROR('CC_CreateMonitoringPolicy: failed to CC_AddManagementGroup for MGGUID %s',
				18,-1,@mgguidstr)
			SET @rc = -1
			GOTO ERROROUT
		END

		SELECT @localmgid = LocalMGID
			FROM dbo.CC_ManagementGroup
			WHERE MGGUID = @mgguid
		SELECT @myrowcount = @@ROWCOUNT, @myerror = @@ERROR
		IF (@localmgid < 1 OR @myerror <> 0)
		BEGIN
			SET @mgguidstr = cast(@mgguid AS varchar(36))
			RAISERROR('CC_CreateMonitoringPolicy: failed to find @localmgid for MGGUID %s',
				18,-1,@mgguidstr)
			SET @rc = -1
			GOTO ERROROUT
		END
	END
	ELSE
	BEGIN
		SET @mgguidstr = cast(@mgguid AS varchar(36))
		RAISERROR('CC_CreateMonitoringPolicy: failed to find @localmgid for MGGUID %s',
			18,-1,@mgguidstr)
		SET @rc = -1
		GOTO ERROROUT
	END
END
IF (@myrowcount <> 1)
BEGIN
	SET @mgguidstr = cast(@mgguid AS varchar(36))
	RAISERROR('CC_CreateMonitoringPolicy: failed to uniquely find LocalMGID for MGGUID(%s)',
		18,-1, @mgguidstr)
	SET @rc = -1
	GOTO ERROROUT
END
DECLARE @count int
SET @count = 0
SELECT @count = COUNT(*) FROM dbo.VirtualKS WHERE Name = @ksgname
IF (@@ERROR <> 0 OR @count <> 1)
BEGIN
	RAISERROR('CC_CreateMonitoringPolicy: The number (%d) of VirtualKS with @ksgname(%s) is not 1.',
		18,-1, @count, @ksgname)
	SET @rc = -1
	GOTO ERROROUT
END




SELECT @count = COUNT(*) FROM dbo.CC_MonitoringPolicy
	WHERE LocalMGID = @localmgid
	AND KSGName = @ksgname
	AND IsDeleted = 1
IF (@@ERROR <> 0 OR @count > 1)
BEGIN
	RAISERROR('CC_CreateMonitoringPolicy: failed to SELECT @count = COUNT(*) FROM dbo.CC_MonitoringPolicy 2 @localmgid = %d, @ksgname = %s, @count = %d.',
		18,-1, @localmgid, @ksgname, @count)
	SET @rc = -1
	GOTO ERROROUT

END
ELSE 
IF (@count = 1) 
BEGIN
	UPDATE dbo.CC_MonitoringPolicy
		SET	IsDeleted = 0,
			NumberOfRetry = @numberofretry
		WHERE  LocalMGID = @localmgid
		AND KSGName = @ksgname
	SELECT @myrowcount = @@ROWCOUNT, @myerror = @@ERROR
	IF (@myerror <> 0)
	BEGIN
		RAISERROR('CC_CreateMonitoringPolicy: failed to UPDATE dbo.CC_MonitoringPolicy @localmgid = %d, @ksgname = %s.',
			18,-1, @localmgid, @ksgname)
		SET @rc = -1
		GOTO ERROROUT

	END
	IF (@myrowcount <> 1 OR @myrowcount IS NULL)
	BEGIN
		RAISERROR('CC_CreateMonitoringPolicy: @@ROWCOUNT(%d) is not 1 for UPDATE dbo.CC_MonitoringPolicy @localmgid = %d, @ksgname = %s.',
			18,-1, @myrowcount, @localmgid, @ksgname)
		SET @rc = -1
		GOTO ERROROUT
	END
	goto OKOUT
END



SELECT @count = COUNT(*) FROM dbo.CC_MonitoringPolicy
	WHERE LocalMGID = @localmgid
	AND KSGName = @ksgname
	AND IsDeleted = 0
IF (@@ERROR <> 0 OR @count > 1)
BEGIN
	RAISERROR('CC_CreateMonitoringPolicy: failed to SELECT @count = COUNT(*) FROM dbo.CC_MonitoringPolicy 2 @localmgid = %d, @ksgname = %s, @count = %d.',
		10,-1, @localmgid, @ksgname, @count)
	SET @rc = -1
	GOTO ERROROUT

END
ELSE IF (@count = 1) 
BEGIN
	UPDATE dbo.CC_MonitoringPolicy
		SET	NumberOfRetry = @numberofretry
		WHERE  LocalMGID = @localmgid
		AND KSGName = @ksgname
	SELECT @myrowcount = @@ROWCOUNT, @myerror = @@ERROR
	IF (@myerror <> 0)
	BEGIN
		RAISERROR('CC_CreateMonitoringPolicy: (2) failed to UPDATE dbo.CC_MonitoringPolicy @localmgid = %d, @ksgname = %s.',
			18,-1, @localmgid, @ksgname)
		SET @rc = -1
		GOTO ERROROUT

	END
	IF (@myrowcount <> 1 OR @myrowcount IS NULL)
	BEGIN
		RAISERROR('CC_CreateMonitoringPolicy: (2) @@ROWCOUNT(%d) is not 1 for UPDATE dbo.CC_MonitoringPolicy @localmgid = %d, @ksgname = %s.',
			18,-1, @myrowcount, @localmgid, @ksgname)
		SET @rc = -1
		GOTO ERROROUT
	END
	goto OKOUT
END



INSERT INTO dbo.CC_MonitoringPolicy VALUES (@localmgid, @ksgname, 0, @numberofretry, NULL, NULL, NULL, NULL)
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_CreateMonitoringPolicy: Failed to INSERT INTO dbo.CC_MonitoringPolicy VALUES (@localmgid, @ksgname, 0, NULL, NULL), @localmgid = %d, @ksgname = %s.',
		18,-1, @localmgid, @ksgname)
	SET @rc = -1
	GOTO ERROROUT
END

ERROROUT:
exec master..nqp_sp_error @pidx
RETURN @rc

OKOUT:
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


