IF OBJECT_ID ( 'dbo.QDW_UpdateReturn', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[QDW_UpdateReturn]
GO


CREATE PROCEDURE [dbo].[QDW_UpdateReturn]
WITH ENCRYPTION
AS
DECLARE @mt int
EXEC dbo.QDW_UpdateArchiveDataReturn


EXEC dbo.QDW_UpdateObjectReturn


EXEC dbo.QDW_UpdateJobReturn


EXEC dbo.QDW_UpdateEventReturn


EXEC dbo.QDW_UpdateActionReturn


UPDATE dbo.QDW_DTSModTime
 SET StartModTime = EndModTime
  FROM dbo.QDW_DTSModTime 
   WHERE tabid = 14


EXEC dbo.QDW_FetchEndModTime 'ViewHierarchy', @mt OUTPUT
UPDATE dbo.ViewHierarchy
 SET QDW_Flag = 0
  WHERE ModificationTime <= @mt 
  AND QDW_Flag IS NULL


EXEC dbo.QDW_FetchEndModTime 'ViewServerObject', @mt OUTPUT
UPDATE dbo.ViewServerObject
 SET QDW_Flag = 0
  WHERE ModificationTime <= @mt 
  AND QDW_Flag IS NULL


EXEC dbo.QDW_FetchEndModTime 'JobObject', @mt OUTPUT
UPDATE dbo.JobObject
 SET QDW_Flag = 0
  WHERE ModificationTime <= @mt 
  AND QDW_Flag IS NULL


EXEC dbo.QDW_UpdateEndModTime 'Version', 0


EXEC dbo.QDW_UpdateEndModTime 'licensesum', 0


EXEC dbo.QDW_UpdateEndModTime 'ObjectType', 0


EXEC dbo.QDW_UpdateEndModTime 'Views', 0


EXEC dbo.QDW_UpdateEndModTime 'Component', 0

RETURN 0


GO


