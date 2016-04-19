IF OBJECT_ID ( 'dbo.CreateKPW', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateKPW]
GO


CREATE PROCEDURE [dbo].[CreateKPW]
	@machineobjid int,
	@netiqpwd varbinary(255),
	@sapwd varbinary(255),
	@smspwd varbinary(255),
	@exchprofile varbinary(255),
	@exchmailbox varbinary(255)
WITH ENCRYPTION
AS
DECLARE @id int, @kpwid int
EXEC @id = dbo.CreateKPWex @kpwid output, @machineobjid, 'sql', 'sa', @sapwd, NULL, NULL
IF (@id <> 0) GOTO OVEROUT
EXEC @id = dbo.CreateKPWex @kpwid output, @machineobjid, 'sql', 'netiq', @netiqpwd, NULL, NULL
IF (@id <> 0) GOTO OVEROUT
EXEC @id = dbo.CreateKPWex @kpwid output, @machineobjid, 'sms', 'sa', @netiqpwd, NULL, NULL
IF (@id <> 0) GOTO OVEROUT
EXEC @id = dbo.CreateKPWex @kpwid output, @machineobjid, 'exch', 'netiq', @exchmailbox, @exchprofile, NULL
IF (@id <> 0) GOTO OVEROUT
RETURN 0
OVEROUT:
BEGIN
  RAISERROR('CreateKPW: failed to create kpw entries', 18, -1)
  RETURN -1
END


GO


