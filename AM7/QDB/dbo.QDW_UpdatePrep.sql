IF OBJECT_ID ( 'dbo.QDW_UpdatePrep', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[QDW_UpdatePrep]
GO


CREATE PROCEDURE [dbo].[QDW_UpdatePrep]
WITH ENCRYPTION
AS
DECLARE @mt INT
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'QDW_UpdatePrep', @pidx output, @stime output



EXEC dbo.QDW_UpdateMap_Type




EXEC dbo.QDW_UpdateServerGroupTable




SELECT @mt = MAX(ModificationTime)
 FROM dbo.Object (NOLOCK)
  WHERE QDW_Flag IS NULL
IF (@mt IS NOT NULL)
BEGIN
	EXEC dbo.QDW_UpdateEndModTime 'Object', @mt 
END
EXEC dbo.QDW_UpdateObject


SELECT @mt = MAX(ModificationTime) 
 FROM dbo.JobObject (NOLOCK)
  WHERE QDW_Flag IS NULL
IF (@mt IS NOT NULL)
BEGIN
	EXEC dbo.QDW_UpdateEndModTime 'JobObject', @mt 
END

SELECT @mt = MAX(ModificationTime) 
 FROM dbo.ViewHierarchy (NOLOCK)
  WHERE QDW_Flag IS NULL
IF (@mt IS NOT NULL)
BEGIN
	EXEC dbo.QDW_UpdateEndModTime 'ViewHierarchy', @mt 
END

SELECT @mt = MAX(ModificationTime) 
 FROM dbo.ViewServerObject (NOLOCK)
  WHERE QDW_Flag IS NULL
IF (@mt IS NOT NULL)
BEGIN
	EXEC dbo.QDW_UpdateEndModTime 'ViewServerObject', @mt 
END

SELECT @mt = MAX(ModificationTime) 
 FROM dbo.ArchiveDataHeader (NOLOCK)
  WHERE QDW_Flag = 1  
IF (@mt IS NOT NULL)
BEGIN
	EXEC dbo.QDW_UpdateEndModTime 'ArchiveDataHeader', @mt 
END


EXEC dbo.QDW_UpdateArchiveData


SELECT @mt = MAX(ModificationTime) 
 FROM dbo.Job (NOLOCK)
  WHERE QDW_Flag IS NULL
IF (@mt IS NOT NULL)
BEGIN
	EXEC dbo.QDW_UpdateEndModTime 'Job', @mt 
END
EXEC dbo.QDW_UpdateJob

SELECT @mt = MAX(ModificationTime) 
 FROM dbo.Event (NOLOCK)
  WHERE QDW_Flag IS NULL
IF (@mt IS NOT NULL)
BEGIN
	EXEC dbo.QDW_UpdateEndModTime 'Event', @mt 
END




SELECT @mt = MAX(mt)
 FROM dbo.timezone (NOLOCK)
IF (@mt IS NOT NULL)
BEGIN
	EXEC dbo.QDW_UpdateEndModTime 'timezone', @mt 
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


