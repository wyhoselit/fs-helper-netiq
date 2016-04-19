IF OBJECT_ID ( 'dbo.nqListUserRole', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[nqListUserRole]
GO


CREATE PROCEDURE [dbo].[nqListUserRole] 
	@username varchar(128) = NULL
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @roleid4username int
IF (@username IS NULL OR @username = 'currentuser')
BEGIN
	SELECT @username = USER_NAME()
END

BEGIN TRANSACTION nqListUserRole
SAVE TRANSACTION nqListUserRole





DELETE dbo.SUserRole WHERE UserName = @username
IF (@@ERROR <> 0)
BEGIN
  ROLLBACK TRANSACTION nqListUserRole
  COMMIT TRANSACTION nqListUserRole
  RAISERROR('nqListUserRole: delete SUserRole for %s failed',18,-1,@username)
  RETURN -1
END










IF (UPPER(@username) = 'SA') OR (UPPER(@username) = 'DBO') 
BEGIN
	INSERT dbo.SUserRole (UserName, RoleID)	
	 SELECT DISTINCT @username, RoleID
	  FROM dbo.SRole
	   WHERE RoleName = 'Administrator'
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION nqListUserRole
		COMMIT TRANSACTION nqListUserRole
		RAISERROR('nqListUserRole: insert all SUserRole for username = %s',18,-1,@username)
		RETURN -1
	END
	GOTO commitTran
END


SELECT @roleid4username = RoleID
 FROM dbo.SUser 
  WHERE UserName = @username
IF (@roleid4username IS NOT NULL)
BEGIN
	INSERT dbo.SUserRole (UserName, RoleID) 
	 VALUES (@username, @roleid4username)
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION nqListUserRole
		COMMIT TRANSACTION nqListUserRole
		RAISERROR('nqListUserRole: insert SUserRole for %s failed',18,-1,@username)
		RETURN -1
	END
	GOTO commitTran
END


DECLARE @CurrentRowCount INT					
SELECT id INTO #T FROM sysobjects				
SELECT @CurrentRowCount = @@ROWCOUNT				
DROP TABLE #T							
SET ROWCOUNT 0 							


CREATE TABLE #NTGroup (
	GroupName	varchar(256) NULL,  
	GroupID		smallint NULL,  
	GroupSID	varbinary (85) NULL,  
	HasDBAccess	int NULL, 
	RoleID		int NULL, 
	IsMemberYes	int NULL
	)
IF (@@ERROR <> 0)
BEGIN
  ROLLBACK TRANSACTION nqListUserRole
  COMMIT TRANSACTION nqListUserRole
  RAISERROR('nqListUserRole: failed to create #NTGroup for %s',18,-1,@username)
  SET ROWCOUNT @CurrentRowCount					
  RETURN -1
END

INSERT INTO #NTGroup (GroupName, GroupID, GroupSID, HasDBAccess) EXEC sp_helpntgroup
IF (@@ERROR <> 0)
BEGIN
  ROLLBACK TRANSACTION nqListUserRole
  COMMIT TRANSACTION nqListUserRole
  RAISERROR('nqListUserRole: failed to insert #NTGroup for %s',18,-1,@username)
  SET ROWCOUNT @CurrentRowCount					
  RETURN -1
END

IF EXISTS (SELECT 1 FROM dbo.SUserLookup A FULL JOIN #NTGroup B ON A.SID = B.GroupSID AND A.SID IS NULL)
BEGIN
	INSERT dbo.SUserLookup (SID, SName)
		SELECT DISTINCT GroupSID, SUSER_SNAME(GroupSID)
		FROM #NTGroup
		WHERE GroupSID NOT IN (SELECT SID FROM dbo.SUserLookup)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION nqListUserRole
		COMMIT TRANSACTION nqListUserRole
		RAISERROR('nqListUserRole: failed to insert #NTGroup for %s',18,-1,@username)
		SET ROWCOUNT @CurrentRowCount					
		RETURN -1
	END
END
UPDATE 	#NTGroup
   SET	RoleID = B.RoleID,
	IsMemberYes = IS_MEMBER(dbo.fnLookupUserNameFromSID(A.GroupSID))
  FROM	#NTGroup A, dbo.SUser B
 WHERE	A.GroupName = B.UserName
IF (@@ERROR <> 0)
BEGIN
  ROLLBACK TRANSACTION nqListUserRole
  COMMIT TRANSACTION nqListUserRole
  RAISERROR('nqListUserRole: failed to update #NTGroup for %s',18,-1,@username)
  SET ROWCOUNT @CurrentRowCount					
  RETURN -1
END

DELETE 	#NTGroup 
WHERE 	HasDBAccess <> 1
   OR	IsMemberYes <> 1
   OR	RoleID IS NULL
IF (@@ERROR <> 0)
BEGIN
  ROLLBACK TRANSACTION nqListUserRole
  COMMIT TRANSACTION nqListUserRole
  RAISERROR('nqListUserRole: failed to delete #NTGroup for %s',18,-1,@username)
  SET ROWCOUNT @CurrentRowCount					
  RETURN -1
END

INSERT dbo.SUserRole (UserName, RoleID)	
  SELECT DISTINCT @username, RoleID
  FROM	#NTGroup
  WHERE	RoleID NOT IN (SELECT RoleID 
					   FROM dbo.SUserRole 
					   WHERE UserName = @username)
IF (@@ERROR <> 0)
BEGIN
  ROLLBACK TRANSACTION nqListUserRole
  COMMIT TRANSACTION nqListUserRole
  RAISERROR('nqListUserRole: insert SUserRole for %s failed',18,-1,@username)
  SET ROWCOUNT @CurrentRowCount					
  RETURN -1
END

commitTran:

COMMIT TRANSACTION nqListUserRole
IF (@CurrentRowCount IS NOT NULL) SET ROWCOUNT @CurrentRowCount				
RETURN 0


GO


