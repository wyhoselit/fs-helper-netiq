IF OBJECT_ID ( 'dbo.ifSQLadmin', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[ifSQLadmin]
GO


CREATE PROCEDURE [dbo].[ifSQLadmin]
   @loginname varchar(128) = 'currentuser'
WITH ENCRYPTION
AS
DECLARE @rc int, @roleid int
IF (@loginname='currentuser') AND (USER_NAME()='dbo' OR IS_MEMBER('db_owner') = 1)
BEGIN
	SELECT @rc = 1
END
ELSE
	EXEC @rc = dbo.checkifadmin @loginname, 'SQL'
RETURN @rc



GO


