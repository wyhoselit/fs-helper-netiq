IF OBJECT_ID ( 'dbo.checkifadmin', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[checkifadmin]
GO


CREATE PROCEDURE [dbo].[checkifadmin] 
   @username   VARCHAR(128),
   @mode       VARCHAR(25)='AppManager'  
WITH ENCRYPTION
AS




DECLARE  @rc int, @l_username varchar(128)
SELECT @l_username = @username
IF (@username = 'currentuser')
   SELECT @l_username = USER_NAME()

IF EXISTS (SELECT  usu.name UserName, usg.name GroupName
	     FROM	 sysusers usu, sysmembers mem, sysusers usg
	     WHERE   usu.uid = mem.memberuid
	     AND     mem.groupuid = usg.uid 
	     AND    (usg.name = 'db_owner' OR usg.name = 'dbo') 
         AND     usu.name = @l_username)
    SELECT @rc = 1
ELSE 
BEGIN
	IF (@mode = 'AppManager')
	BEGIN
		exec @rc = dbo.nqListUserRole @l_username
		IF (@rc <> 0) RETURN 0
		IF EXISTS (SELECT U.RoleID 
				FROM dbo.SRole R (NOLOCK), dbo.SUserRole U (NOLOCK) 
				WHERE U.RoleID = R.RoleID
				AND R.RoleName = 'Administrator'
				AND U.UserName= @l_username)
			SELECT @rc = 1
		ELSE
			SELECT @rc = 0
	END
	ELSE SELECT @rc = 0
END
RETURN @rc




GO


