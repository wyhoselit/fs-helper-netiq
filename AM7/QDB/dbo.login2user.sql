IF OBJECT_ID ( 'dbo.login2user', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[login2user]
GO


CREATE PROCEDURE [dbo].[login2user]
	@loginname varchar(128),
	@username varchar(128) out
WITH ENCRYPTION
AS

SELECT @username = USER_NAME()
RETURN 0


GO


