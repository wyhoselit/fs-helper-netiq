IF OBJECT_ID ( 'dbo.CC_AddQDBAdmin', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_AddQDBAdmin]
GO


CREATE PROCEDURE [dbo].[CC_AddQDBAdmin]
	@accountname	varchar(256),
	@pswd		varchar(256),
	@isntaccount	int
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_AddQDBAdmin: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @rc int
DECLARE @username varchar(256)
DECLARE @rightid int
DECLARE @issqladmin int
SET @issqladmin = 0

IF (@isntaccount = 1)
BEGIN
	
	
	declare @backslashindex int
	declare @length int
	SET @length = LEN(@accountname)
	SET @backslashindex = PATINDEX('%\%', @accountname)
	IF (@backslashindex <= 0 OR @backslashindex = @length)
	BEGIN
		RAISERROR ('CC_AddQDBAdmin: @accountname %s should contain ''\''.',18,-1,@accountname)
		RETURN -1
	END
	SELECT @username = SUBSTRING(@accountname, @backslashindex+1, @length-@backslashindex)
	exec @rc = dbo.ifadmin @username
	IF ( @rc = 1) 
	BEGIN
		RETURN 0
	END
	
	IF (@pswd IS NOT NULL AND @pswd <> '')
	BEGIN
		RAISERROR ('CC_AddQDBAdmin: Currently, @pswd(%s) must be NULL or empty.',18,-1,@pswd)
		RETURN -1
	END
	
	
	
	IF NOT EXISTS (select 1 from master..syslogins where name like @accountname)
	BEGIN
		EXEC @rc = sp_grantlogin @accountname
		IF (@rc <> 0 OR @@ERROR <> 0)
		BEGIN
			RAISERROR ('CC_AddQDBAdmin: Failed to sp_grantlogin %s.',18,-1,@accountname)
			RETURN @rc
		END
	END
	
	IF NOT EXISTS (select 1 from sysusers where name like @username OR name like @accountname)
	BEGIN
		EXEC @rc = sp_grantdbaccess @accountname, @username
		IF (@rc <> 0 OR @@ERROR <> 0)
		BEGIN
			RAISERROR ('CC_AddQDBAdmin: Failed to sp_grantdbaccess %s.',18,-1,@accountname)
			RETURN @rc
		END
	END
END
ELSE 
BEGIN
	SET @username = @accountname
	IF NOT EXISTS (select 1 from master..syslogins where name like @username)
	BEGIN
		exec @rc = sp_addlogin @loginame = @username, @passwd = @pswd
		IF (@rc <> 0)
		BEGIN
			RAISERROR ('CC_AddQDBAdmin: sp_addlogin @loginame = %s failed.',18,-1,@username)
			RETURN -1
		END
	END
	IF NOT EXISTS (select 1 from sysusers where name like @username)
	BEGIN
		exec @rc = sp_adduser @username, @username, 'public'
		IF (@rc <> 0)
		BEGIN
			RAISERROR ('CC_AddQDBAdmin: sp_adduser for %s failed.',18,-1,@username)
			RETURN -1
		END
	END
	exec @issqladmin = dbo.ifSQLadmin @username
	IF ( @issqladmin = 1)
	BEGIN
		RETURN 0
	END
END


IF NOT EXISTS (SELECT 1 FROM dbo.SRole) 
BEGIN
	RAISERROR ('CC_AddQDBAdmin: QDB Security is not configured yet. To correct the problem, please run NetIQ Security Manager later and make ''%s'' an Administrator. You need not re-install.',18,-1,@accountname)
	RETURN 9999
END


BEGIN TRANSACTION
DECLARE @adminroleid int
SELECT @adminroleid = RoleID FROM dbo.SRole WHERE RoleName = 'Administrator'
IF (@@ERROR <> 0 OR @@ROWCOUNT <> 1)
BEGIN
	RAISERROR ('CC_AddQDBAdmin: QDB Security is not configured properly. RoleName ''Adminitrator'' is not unique.',18,-1)
	RETURN -1
END
exec @rc = dbo.CreateUser @username, @adminroleid
IF (@rc <> 0 OR @@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION
	RAISERROR ('CC_AddQDBAdmin: Failed to CreateUser @username(%s), 1.',18,-1,@username)
	RETURN -1
END
exec @rc = dbo.GrantRevokeBasicPermission @username, 'ON'
IF (@rc <> 0 OR @@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION
	RAISERROR ('CC_AddQDBAdmin: Failed to GrantRevokeBasicPermission @username(%s), ''ON''.',18,-1,@username)
	RETURN -1
END


DECLARE rightcursor CURSOR FOR SELECT DISTINCT RightID FROM SRoleRight WHERE RoleID=1
OPEN rightcursor
FETCH NEXT FROM rightcursor INTO @rightid
WHILE (@@FETCH_STATUS = 0)
BEGIN
	EXEC @rc = dbo.GrantRevokeRight @username, @rightid, 'ON'
	IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION
		RAISERROR ('CC_AddQDBAdmin: Failed to GrantRevokeRight @username(%s), @rightid(%d), ''ON''.',
			18,-1,@username, @rightid)
		RETURN -1
	END
	FETCH NEXT FROM rightcursor INTO @rightid
END
DEALLOCATE rightcursor

COMMIT TRANSACTION
RETURN 0


GO


