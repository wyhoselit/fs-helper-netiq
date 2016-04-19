IF OBJECT_ID ( 'dbo.SetLickey', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[SetLickey]
GO


CREATE PROCEDURE [dbo].[SetLickey]
	@cnt int, @licenseno varbinary(255),	
	@lid1 int, @submittime1 int, @status1 int, @lickey1 varbinary(255),
	@lid2 int, @submittime2 int, @status2 int, @lickey2 varbinary(255),
	@lid3 int, @submittime3 int, @status3 int, @lickey3 varbinary(255),
	@lid4 int, @submittime4 int, @status4 int, @lickey4 varbinary(255),
	@lid5 int, @submittime5 int, @status5 int, @lickey5 varbinary(255),
	@lid6 int, @submittime6 int, @status6 int, @lickey6 varbinary(255),
	@lid7 int, @submittime7 int, @status7 int, @lickey7 varbinary(255),
	@lid8 int, @submittime8 int, @status8 int, @lickey8 varbinary(255),
	@lid9 int, @submittime9 int, @status9 int, @lickey9 varbinary(255),
	@lid10 int, @submittime10 int, @status10 int, @lickey10 varbinary(255)
WITH ENCRYPTION
AS

DECLARE @rc int
IF (@cnt < 0 OR @cnt > 10)
BEGIN
  RAISERROR('SetLickey: invalid count %d',18,-1,@cnt)
  RETURN -1
END
IF (@licenseno IS NOT NULL)
BEGIN
  
  UPDATE dbo.Site SET LicenseNo=@licenseno
  IF (@@ERROR<>0)
  BEGIN
    RAISERROR('setlickey: failed to update Site.LicenseNo',18,-1)
    RETURN -1
  END
END
IF (@cnt > 0)
  EXEC @rc = dbo.set_lickey @lid1, @submittime1, @status1, @lickey1
IF (@cnt > 1)
  EXEC @rc = dbo.set_lickey @lid2, @submittime2, @status2, @lickey2
IF (@cnt > 2)
  EXEC @rc = dbo.set_lickey @lid3, @submittime3, @status3, @lickey3
IF (@cnt > 3)
  EXEC @rc = dbo.set_lickey @lid4, @submittime4, @status4, @lickey4
IF (@cnt > 4)
  EXEC @rc = dbo.set_lickey @lid5, @submittime5, @status5, @lickey5
IF (@cnt > 5)
  EXEC @rc = dbo.set_lickey @lid6, @submittime6, @status6, @lickey6
IF (@cnt > 6)
  EXEC @rc = dbo.set_lickey @lid7, @submittime7, @status7, @lickey7
IF (@cnt > 7)
  EXEC @rc = dbo.set_lickey @lid8, @submittime8, @status8, @lickey8
IF (@cnt > 8)
  EXEC @rc = dbo.set_lickey @lid9, @submittime9, @status9, @lickey9
IF (@cnt > 9)
  EXEC @rc = dbo.set_lickey @lid10, @submittime10, @status10, @lickey10
RETURN 0


GO


