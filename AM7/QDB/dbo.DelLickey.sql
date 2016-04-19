IF OBJECT_ID ( 'dbo.DelLickey', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DelLickey]
GO


CREATE PROCEDURE [dbo].[DelLickey]
	@cnt int, @licenseno varbinary(255),	
	@lid1 int,
	@lid2 int,
	@lid3 int,
	@lid4 int,
	@lid5 int,
	@lid6 int,
	@lid7 int,
	@lid8 int,
	@lid9 int,
	@lid10 int
WITH ENCRYPTION
AS

DECLARE @rc int
DECLARE @stime int, @pidx int

exec master..nqp_sp_try 'DelLickey', @pidx output, @stime output

IF (@cnt < 0 OR @cnt > 10)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('DelLickey: invalid count %d',18,-1,@cnt)
  RETURN -1
END

IF (@licenseno IS NOT NULL)
BEGIN
  
  UPDATE dbo.Site SET LicenseNo=@licenseno
  IF (@@ERROR<>0)
  BEGIN
    exec master..nqp_sp_error @pidx
    RAISERROR('DelLickey: failed to update Site.LicenseNo',18,-1)
    RETURN -1
  END
END

IF (@cnt > 0)
  EXEC @rc = dbo.del_lickey @lid1
IF (@cnt > 1)
  EXEC @rc = dbo.del_lickey @lid2
IF (@cnt > 2)
  EXEC @rc = dbo.del_lickey @lid3
IF (@cnt > 3)
  EXEC @rc = dbo.del_lickey @lid4
IF (@cnt > 4)
  EXEC @rc = dbo.del_lickey @lid5
IF (@cnt > 5)
  EXEC @rc = dbo.del_lickey @lid6
IF (@cnt > 6)
  EXEC @rc = dbo.del_lickey @lid7
IF (@cnt > 7)
  EXEC @rc = dbo.del_lickey @lid8
IF (@cnt > 8)
  EXEC @rc = dbo.del_lickey @lid9
IF (@cnt > 9)
  EXEC @rc = dbo.del_lickey @lid10
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


