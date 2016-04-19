IF OBJECT_ID ( 'dbo.ifadmin', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[ifadmin]
GO


CREATE PROCEDURE [dbo].[ifadmin]
   @loginname varchar(128) = 'currentuser'
WITH ENCRYPTION
AS
DECLARE @rc int, @roleid int
IF (@loginname='currentuser') AND (USER_NAME()='dbo' OR IS_MEMBER('db_owner') = 1)
BEGIN
	SELECT @rc = 1
END
ELSE
	EXEC @rc = dbo.checkifadmin @loginname
RETURN @rc


GO


