IF OBJECT_ID ( 'dbo.GetViewSrvTypeMask', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetViewSrvTypeMask]
GO


CREATE PROCEDURE [dbo].[GetViewSrvTypeMask]
	@viewid int,
	@srvobjid int	
WITH ENCRYPTION
AS
DECLARE @rc int
IF NOT EXISTS (SELECT ViewID FROM dbo.Views (NOLOCK) WHERE ViewID=@viewid)
BEGIN
	RAISERROR('GetViewSrvTypeMask: invalid viewid %d',18,-1,@viewid)
	RETURN -1
END

IF (@srvobjid = 0)
BEGIN
	SELECT DISTINCT O.TypeID
	FROM dbo.ViewHierarchy V (NOLOCK), dbo.Object O (NOLOCK)
 	WHERE V.ViewID = @viewid
	AND V.ObjID = O.ObjID
	AND O.TypeID > 1
	AND V.Status&0x08000000 = 0
	AND O.Status&0x08000000 = 0
END
ELSE
BEGIN
	IF NOT EXISTS (SELECT ObjID FROM dbo.ViewHierarchy (NOLOCK) WHERE ViewID=@viewid AND ObjID=@srvobjid AND Status&0x08000000=0)
	BEGIN
		RAISERROR('GetViewSrvTypeMask: invalid srvobjid %d in viewid %d',18,-1,@srvobjid,@viewid)
		RETURN -1
	END

	SELECT DISTINCT O.TypeID
	FROM dbo.ViewHierarchy V (NOLOCK), dbo.Object O (NOLOCK)
 	WHERE V.ViewID = @viewid
	AND V.ObjID = O.ObjID
	AND O.RootSrvObjID = @srvobjid
	AND O.TypeID > 1
	AND V.Status&0x08000000 = 0
	AND O.Status&0x08000000 = 0
END
RETURN 0


GO


