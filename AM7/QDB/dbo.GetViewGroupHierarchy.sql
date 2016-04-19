IF OBJECT_ID ( 'dbo.GetViewGroupHierarchy', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetViewGroupHierarchy]
GO


CREATE PROCEDURE [dbo].[GetViewGroupHierarchy]
	@viewid int
WITH ENCRYPTION
AS
IF NOT EXISTS (SELECT ViewID FROM dbo.Views WHERE ViewID=@viewid)
BEGIN
	RAISERROR('GetViewGroupHierarchy: invalid viewid %d',18,-1,@viewid)
	RETURN -1
END
SELECT V.ObjID,V.ParentObjID,O.Name
	FROM dbo.ViewHierarchy V (NOLOCK), dbo.Object O (NOLOCK)
	WHERE ViewID=@viewid
	AND V.ObjID=O.ObjID
	AND O.TypeID=1
	AND V.Status&0x08000000=0
	AND O.Status&0x08000000=0
	ORDER BY V.ObjID
RETURN 0


GO


