IF OBJECT_ID ( 'dbo.SetLicbundle', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[SetLicbundle]
GO


CREATE PROCEDURE [dbo].[SetLicbundle]
	@cnt int, @deltable int,
	@id1 int, @lid1 int, 
	@id2 int, @lid2 int, 
	@id3 int, @lid3 int, 
	@id4 int, @lid4 int, 
	@id5 int, @lid5 int
WITH ENCRYPTION
AS

DECLARE @rc int
IF (@cnt < 1 OR @cnt > 5)
BEGIN
	RAISERROR('SetLicbundle: invalid count %d',18,-1,@cnt)
	RETURN -1
END
IF (@deltable <> 0)
BEGIN
  DELETE dbo.licensesumBundle
  IF (@@ERROR<>0)
  BEGIN
    RAISERROR('SetLicbundle: failed to delete licenseBundle',18,-1)
    RETURN -1
  END
END

IF (@cnt > 0)
BEGIN
	INSERT dbo.licensesumBundle (id, licenseid)
	 VALUES (@id1, @lid1)
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('SetLicbundle: failed to insert into licensebundle 1', 18,-1)
		RETURN -1
	END
END
IF (@cnt > 1)
BEGIN
	INSERT dbo.licensesumBundle (id, licenseid)
	 VALUES (@id2, @lid2)
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('SetLicbundle: failed to insert into licensebundle 2', 18,-1)
		RETURN -1
	END
END
IF (@cnt > 2)
BEGIN
	INSERT dbo.licensesumBundle (id, licenseid)
	 VALUES (@id3, @lid3)
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('SetLicbundle: failed to insert into licensebundle 3', 18,-1)
		RETURN -1
	END
END
IF (@cnt > 3)
BEGIN
	INSERT dbo.licensesumBundle (id, licenseid)
	 VALUES (@id4, @lid4)
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('SetLicbundle: failed to insert into licensebundle 4', 18,-1)
		RETURN -1
	END
END
IF (@cnt > 4)
BEGIN
	INSERT dbo.licensesumBundle (id, licenseid)
	 VALUES (@id5, @lid5)
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('SetLicbundle: failed to insert into licensebundle 5', 18,-1)
		RETURN -1
	END
END
RETURN 0


GO


