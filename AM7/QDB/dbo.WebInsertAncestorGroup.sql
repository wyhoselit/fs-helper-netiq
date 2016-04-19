IF OBJECT_ID ( 'dbo.WebInsertAncestorGroup', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[WebInsertAncestorGroup]
GO




CREATE PROCEDURE [dbo].[WebInsertAncestorGroup]
	@objid int,
	@ancestorid uniqueidentifier
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @mt int
EXEC master..nq_time @mt output
INSERT INTO tmp_WebAncestorGroups (ObjID, ModificationTime, AncestorID)
 VALUES (@objid, @mt, @ancestorid)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('SetLicbundle: failed to insert into tmp_WebAncestorGroups', 18,-1)
  RETURN -1
END
RETURN 0


GO


