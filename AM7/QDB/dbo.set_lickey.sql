IF OBJECT_ID ( 'dbo.set_lickey', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[set_lickey]
GO


CREATE PROCEDURE [dbo].[set_lickey]
	@lid int,
	@submittime int,
	@status int,
	@lickey varbinary(255)
WITH ENCRYPTION
AS
IF (@lid = 0)
BEGIN
  INSERT dbo.licensekey (submittime, status, lickey) VALUES (@submittime, @status, @lickey)
  IF (@@ERROR<>0)
  BEGIN
    RAISERROR('set_lickey: failed to insert into dbo.licensekey',18,-1)
    RETURN -1
  END
  RETURN 0
END
ELSE
BEGIN
  UPDATE dbo.licensekey   
   SET submittime = @submittime,
       status = @status,
       lickey=@lickey
	WHERE lid=@lid
  IF (@@ROWCOUNT<>1 OR @@ERROR<>0)
  BEGIN
    RAISERROR('set_lickey: failed to update lid %d',18,-1,@lid)
    RETURN -1 
  END
  RETURN 0
END


GO


