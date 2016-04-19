IF OBJECT_ID ( 'dbo.SetLicmap', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[SetLicmap]
GO


CREATE PROCEDURE [dbo].[SetLicmap]
	@cnt int, @deltable int,
	@id1 int, @string11 varchar(128), @string12 varchar(128), @string13 varchar(128), @string14 varchar(128), @string15 varchar(128), @string16 varchar(128), @string17 varchar(128), @string18 varchar(128), 
	@id2 int, @string21 varchar(128), @string22 varchar(128), @string23 varchar(128), @string24 varchar(128), @string25 varchar(128), @string26 varchar(128), @string27 varchar(128), @string28 varchar(128), 
	@id3 int, @string31 varchar(128), @string32 varchar(128), @string33 varchar(128), @string34 varchar(128), @string35 varchar(128), @string36 varchar(128), @string37 varchar(128), @string38 varchar(128), 
	@id4 int, @string41 varchar(128), @string42 varchar(128), @string43 varchar(128), @string44 varchar(128), @string45 varchar(128), @string46 varchar(128), @string47 varchar(128), @string48 varchar(128), 
	@id5 int, @string51 varchar(128), @string52 varchar(128), @string53 varchar(128), @string54 varchar(128), @string55 varchar(128), @string56 varchar(128), @string57 varchar(128), @string58 varchar(128)
WITH ENCRYPTION
AS

DECLARE @rc int
IF (@cnt < 1 OR @cnt > 5)
BEGIN
	RAISERROR('SetLicmap: invalid count %d',18,-1,@cnt)
	RETURN -1
END
IF (@deltable <> 0)
BEGIN
  DELETE dbo.licensemapping
  IF (@@ERROR<>0)
  BEGIN
    RAISERROR('SetLicmap: failed to delete licensemap',18,-1)
    RETURN -1
  END
END

IF (@cnt > 0)
BEGIN
	INSERT dbo.licensemapping (id, String1, String2, String3, String4, String5, String6, String7, String8)
	 VALUES (@id1, @string11, @string12, @string13, @string14, @string15, @string16, @string17, @string18)
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('SetLicmap: failed to insert into licensemap 1', 18,-1)
		RETURN -1
	END
END
IF (@cnt > 1)
BEGIN
	INSERT dbo.licensemapping (id, String1, String2, String3, String4, String5, String6, String7, String8)
	 VALUES (@id2, @string21, @string22, @string23, @string24, @string25, @string26, @string27, @string28)
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('SetLicmap: failed to insert into licensemap 2', 18,-1)
		RETURN -1
	END
END
IF (@cnt > 2)
BEGIN
	INSERT dbo.licensemapping (id, String1, String2, String3, String4, String5, String6, String7, String8)
	 VALUES (@id3, @string31, @string32, @string33, @string34, @string35, @string36, @string37, @string38)
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('SetLicmap: failed to insert into licensemap 3', 18,-1)
		RETURN -1
	END
END
IF (@cnt > 3)
BEGIN
	INSERT dbo.licensemapping (id, String1, String2, String3, String4, String5, String6, String7, String8)
	 VALUES (@id4, @string41, @string42, @string43, @string44, @string45, @string46, @string47, @string48)
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('SetLicmap: failed to insert into licensemap 4', 18,-1)
		RETURN -1
	END
END
IF (@cnt > 4)
BEGIN
	INSERT dbo.licensemapping (id, String1, String2, String3, String4, String5, String6, String7, String8)
	 VALUES (@id5, @string51, @string52, @string53, @string54, @string55, @string56, @string57, @string58)
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('SetLicmap: failed to insert into licensemap 5', 18,-1)
		RETURN -1
	END
END
RETURN 0


GO


