IF OBJECT_ID ( 'dbo.GrantRevokeBasicPermission', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GrantRevokeBasicPermission]
GO


CREATE PROCEDURE [dbo].[GrantRevokeBasicPermission] 
      @username varchar(128),
      @status   varchar(20)   
WITH ENCRYPTION
AS
DECLARE @rc1 int, @rc2 int, @rc3 int
DECLARE @ifadmin int


IF UPPER(SUBSTRING(@status,2,1))='F'
  SELECT @status = 'OFF'
ELSE
  SELECT @status = 'ON'

SELECT @status = UPPER(@status)

EXEC @rc1 =dbo.GrantRevokeBasicSelect @username, @status
EXEC @rc2 =dbo.GrantRevokeBasicExecute @username, @status

EXEC @ifadmin = dbo.checkifadmin @username  

IF (@ifadmin =1)
BEGIN
	EXEC ('GRANT INSERT,DELETE,UPDATE ON dbo.Preference TO [' +@username+ '] WITH GRANT OPTION') 
END
ELSE
BEGIN
	EXEC ('GRANT INSERT,DELETE,UPDATE ON dbo.Preference TO [' +@username+']') 
END

IF (@status = 'ON')
BEGIN
	EXEC @rc3 =dbo.GrantRevokeBasicRights @username, 'OFF'
END
ELSE
BEGIN
	SELECT @rc3 = 0
END

IF (@rc1 <>0)
BEGIN
	RAISERROR('GrantRevokeBasicPermission: Error occurred in GrantRevokeBasicSelect',18,-1)
	RETURN -1020
END

IF (@rc2 <>0)
BEGIN
	RAISERROR('GrantRevokeBasicPermission: Error occurred in GrantRevokeBasicExecute',18,-1)
	RETURN -1021
END

IF (@rc3 <>0)
BEGIN
	RAISERROR('GrantRevokeBasicPermission: Error occurred in GrantRevokeBasicRights',18,-1)
	RETURN -1022
END

RETURN 0



GO


