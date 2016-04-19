IF OBJECT_ID ( 'dbo.GetViewSrvTypeMask2', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetViewSrvTypeMask2]
GO


CREATE PROCEDURE [dbo].[GetViewSrvTypeMask2]
	@viewid int
WITH ENCRYPTION
AS
IF NOT EXISTS (SELECT ViewID FROM dbo.Views (NOLOCK) WHERE ViewID=@viewid)
BEGIN
	RAISERROR('GetViewSrvTypeMask2: invalid viewid %d',18,-1,@viewid)
	RETURN -1
END

SELECT O.RootSrvObjID,O.TypeID
	FROM dbo.ViewHierarchy V (NOLOCK), dbo.Object O (NOLOCK)
 	WHERE V.ViewID = @viewid
	AND V.ObjID = O.ObjID
	AND O.TypeID > 1
	AND V.Status&0x08000000 = 0
	AND O.Status&0x08000000 = 0
	ORDER BY O.RootSrvObjID
RETURN 0


GO


