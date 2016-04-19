IF OBJECT_ID ( 'dbo.GetParentObjID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetParentObjID]
GO


CREATE PROCEDURE [dbo].[GetParentObjID]
     @objid int,
	 @viewid int,
	 @pobjid int out
WITH ENCRYPTION
AS
IF EXISTS (SELECT ObjID FROM dbo.Object (NOLOCK) WHERE ObjID=@objid AND Status & 0x08000000 = 0x08000000)
BEGIN
  RAISERROR('GetParentObjID: invalid  objid %d',18, -1, @objid)
  RETURN -1
END

IF NOT EXISTS (SELECT ViewID FROM dbo.Views (NOLOCK) WHERE ViewID = @viewid)
BEGIN
  RAISERROR('GetParentObjID: invalid  viewid %d',18, -1, @viewid)
  RETURN -1
END

SELECT @pobjid = ParentObjID 
 FROM dbo.ViewHierarchy (NOLOCK) 
  WHERE ObjID = @objid
   AND ViewID = @viewid 
   AND Status & 0x08000000 = 0
IF (@@ROWCOUNT <> 1 OR @pobjid IS  NULL)
BEGIN
  RAISERROR('GetParentObjID: found corrupted ViewHierarchy table, objid %d, viewid %d',
	18, -1, @objid, @viewid)
  RETURN -1
END
RETURN 0


GO


