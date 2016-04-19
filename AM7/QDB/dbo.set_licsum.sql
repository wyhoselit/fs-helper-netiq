IF OBJECT_ID ( 'dbo.set_licsum', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[set_licsum]
GO


CREATE PROCEDURE [dbo].[set_licsum]
	@id int,
	@qty int,
	@expiration int,
	@viewname varchar(20),
	@dispname varchar(255),
	@status int
WITH ENCRYPTION
AS
IF EXISTS (SELECT id FROM dbo.licensesum WHERE id=@id)
BEGIN
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('set_licsum: failed in IF EXISTS (SELECT id FROM dbo.licensesum...', 18, -1) 
		RETURN -1
	END

  UPDATE dbo.licensesum
    SET qty = @qty^0xAFB,
	    expiration = @expiration^0xAFB,
		viewname = @viewname,
		displayname = @dispname,
		status = @status
    WHERE id = @id
  IF (@@ERROR<>0)
  BEGIN
    RAISERROR('set_licsum: failed to update dbo.licensesum (%d,%d)',18,-1,@id,@qty)
    RETURN -1
  END
END
ELSE
BEGIN
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('set_licsum: failed in IF EXISTS (SELECT id FROM dbo.licensesum...', 18, -1) 
		RETURN -1
	END

  INSERT dbo.licensesum (id, qty, expiration, viewname, displayname,status) 
   VALUES (@id, @qty^0xAFB, @expiration^0xAFB, @viewname, @dispname,@status)
  IF (@@ERROR<>0)
  BEGIN
    RAISERROR('set_licsum: failed to insert dbo.licensesum (%d,%d)',18,-1,@id,@qty)
    RETURN -1
  END
END
RETURN 0


GO


