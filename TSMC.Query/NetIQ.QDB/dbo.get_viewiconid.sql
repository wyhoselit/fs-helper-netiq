IF OBJECT_ID ( 'dbo.get_viewiconid', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[get_viewiconid]
GO


CREATE PROCEDURE [dbo].[get_viewiconid]
	@viewid int,
	@objid int,
	@iconid int out
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @row int, @nextobjid int, @rc int, @dummy int
SELECT @row = 1, @rc = -1

SELECT 	@iconid=H.IconID
  FROM 	dbo.Object O (NOLOCK),dbo.ViewHierarchy H (NOLOCK)
  WHERE ViewID=@viewid
  AND H.ObjID=@objid
  AND O.ObjID=@objid
  AND O.TypeID > 1
  AND O.Status&0x08000000=0
  AND H.Status&0x08000000=0
IF (@@ROWCOUNT = 1) RETURN 0

SELECT 	@dummy=COUNT(DISTINCT ObjID)
  FROM 	dbo.ViewHierarchy (NOLOCK)
  WHERE 	ViewID=@viewid 
  AND 	ParentObjID=@objid
  AND	Status&0x08000000=0

WHILE (@dummy > 0)
BEGIN
	SET ROWCOUNT @dummy

	SELECT 	@nextobjid=ObjID 
	  FROM 	dbo.ViewHierarchy 
	  WHERE 	ViewID=@viewid 
	  AND 	ParentObjID=@objid
	  AND Status&0x08000000=0

	SET ROWCOUNT 0

	SELECT @dummy = @dummy -1

	IF (@nextobjid IS NOT NULL) 
	  BEGIN
	 	EXEC @rc = dbo.get_viewiconid @viewid, @nextobjid, @iconid out
		IF (@rc = 0) RETURN 0
		SELECT @row = @row+1
  	  END
	ELSE RETURN -1  
END
RETURN -1


GO


