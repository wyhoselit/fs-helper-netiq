IF OBJECT_ID ( 'dbo.CreateUser', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateUser]
GO


CREATE PROCEDURE [dbo].[CreateUser]
	@username varchar(128),
	@roleid int
WITH ENCRYPTION
AS

Declare @mode varchar(128), @sqlmode int

CREATE TABLE #suser
      (UserName  varchar(128)  NULL,
       LoginName varchar(128)  NULL, 
       RoleID    int           NULL, 
       Status    int           NULL, 
       SQLMode   int           NULL) 
exec dbo.getsqlmode @mode out

Select @username = name FROM sysusers WHERE name = @username

If (@@rowcount <> 1)
Begin
  RAISERROR('CreateUser: invalid username %s',18,-1,@username)
  Return -1019
End

Select @roleid=RoleID FROM dbo.SRole WHERE RoleID=@roleid
If (@@rowcount <> 1)
Begin
  RAISERROR('CreateUser: failed to find a role with roleid %d', 18, -1, @roleid)
  Return -1018
End
 
Create Table #dbuser
	( UserName          varchar(128),
  	  GroupName         varchar(128) NULL, 
 	  LoginName         varchar(128) NULL,
 	  DefDBName         varchar(128) NULL,
 	  UserID   			varchar(128),
   	  SUserID           varchar(128))
INSERT INTO #dbuser exec dbo.sp_helpuserx
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CreateUser: failed to insert into #dbuser, user %s, roleid %d', 18, -1, @username,@roleid)
  Return -1
END

INSERT INTO #suser (UserName, LoginName)  SELECT distinct UserName, LoginName FROM #dbuser WHERE UserName = @username
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CreateUser: failed to insert into #suser, user %s, roleid %d', 18, -1, @username,@roleid)
  Return -1
END

UPDATE #suser
  SET UserName = @username,
      RoleID = @roleid,
	  Status = 0,
	  SQLMode = CASE WHEN @mode = 'integrated' THEN 1
	                 WHEN @mode = 'mixed' THEN 2
					 ELSE 0 END
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CreateUser: failed to update #suser, user %s, roleid %d', 18, -1, @username,@roleid)
  Return -1
END

DELETE dbo.SUser WHERE UserName=@username  
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CreateUser: failed to delete SUser, user %s, roleid %d', 18, -1, @username,@roleid)
  Return -1
END

DELETE dbo.SUserRole WHERE UserName=@username  
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CreateUser: failed to update SUserRole, user %s, roleid %d', 18, -1, @username,@roleid)
  Return -1
END

INSERT INTO SUser(UserName, LoginName, RoleID, Status, SQLMode) Select UserName, LoginName, RoleID, Status, SQLMode FROM #suser
If (@@ERROR <> 0)
Begin
  RAISERROR('CreateUser: failed to insert SUser, username %s, roleid %d', 18, -1,@username,@roleid)
  Return -1
End   
INSERT INTO SUserRole(UserName, RoleID) Select UserName, RoleID FROM #suser
If (@@ERROR <> 0)
Begin
  RAISERROR('CreateUser: failed to insert SUserRole, username %s, roleid %d', 18, -1,@username,@roleid)
  Return -1
End   
Return 0


GO


