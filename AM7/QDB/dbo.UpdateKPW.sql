IF OBJECT_ID ( 'dbo.UpdateKPW', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateKPW]
GO


CREATE PROCEDURE [dbo].[UpdateKPW]
	@machinename varchar(128),	
	@netiqpwd varbinary(32),	
	@sapwd varbinary(255),		
	@smspwd varbinary(255),		
	@exchprofile varbinary(255),	
	@exchmailbox varbinary(255),	
	@flag int,
	@machtype int = 0	
WITH ENCRYPTION
AS
DECLARE @kpwid int, @rc int, @needencrypt int
SELECT @machinename=UPPER(@machinename), @needencrypt = CASE WHEN @flag&0x80000000=0x80000000 THEN 0 ELSE 1 END

IF (@flag&0x1=1)
BEGIN 
  IF (@needencrypt=1)
    EXEC @rc = dbo.UpdateKPWex @kpwid out, @machinename, 'sql', 'netiq', @netiqpwd, NULL, NULL, @machtype
  ELSE
    EXEC @rc = dbo.UpdateKPWex2 @kpwid out, @machinename, 'sql', 'netiq', @netiqpwd, NULL, NULL, @machtype
  IF (@rc <> 0) 
  BEGIN
    RAISERROR('UpdateKPW: UpdateKPWex failed with sql/netiq', 18, -1)
    RETURN -1
  END
END
IF (@flag&0x2=2) 
BEGIN
  IF (@needencrypt=1)
    EXEC @rc = dbo.UpdateKPWex @kpwid out, @machinename, 'sql', 'sa', @sapwd, NULL, NULL, @machtype
  ELSE
    EXEC @rc = dbo.UpdateKPWex2 @kpwid out, @machinename, 'sql', 'sa', @sapwd, NULL, NULL, @machtype
  IF (@rc <> 0)
  BEGIN
    RAISERROR('UpdateKPW: UpdateKPWex failed with sql/sa', 18, -1)
    RETURN -1
  END
END
IF (@flag&0x4=4) 
BEGIN
  IF (@needencrypt=1)
    EXEC @rc = dbo.UpdateKPWex @kpwid out, @machinename, 'sms', 'sa', @smspwd, NULL, NULL, @machtype
  ELSE
    EXEC @rc = dbo.UpdateKPWex2 @kpwid out, @machinename, 'sms', 'sa', @smspwd, NULL, NULL, @machtype
  IF (@rc <> 0)
  BEGIN
    RAISERROR('UpdateKPW: UpdateKPWex failed with sms/sa', 18, -1)
    RETURN -1
  END
END
IF (@flag&0x8=8) 
BEGIN
  
  EXEC @rc = dbo.UpdateKPWex2 @kpwid out, @machinename, 'exch', 'netiq', @exchmailbox, @exchprofile, NULL , @machtype
  IF (@rc <> 0)
  BEGIN
    RAISERROR('UpdateKPW: UpdateKPWex failed with exch', 18, -1) 
    RETURN -1
  END
END
RETURN 0


GO


