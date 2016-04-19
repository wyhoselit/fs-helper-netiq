IF OBJECT_ID ( 'dbo.GetViewIconID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetViewIconID]
GO


CREATE PROCEDURE [dbo].[GetViewIconID]
	@viewid int,
	@iconid int out
WITH ENCRYPTION
AS

DECLARE @rootobjid int, @rc int
SELECT @rootobjid = RootObjID FROM dbo.Views WHERE ViewID=@viewid
IF (@@ROWCOUNT<>1)
BEGIN
  RAISERROR('GetViewIconID: invalid viewid %d',18,-1,@viewid)
  RETURN -1
END

IF EXISTS (SELECT V.ObjID
			FROM dbo.ViewHierarchy V (NOLOCK), dbo.Object O (NOLOCK)
			WHERE V.ViewID = @viewid
			AND V.ObjID = O.ObjID
			AND O.TypeID=2	
			AND V.Status & 0x08000000=0
			AND O.Status & 0x08000000=0
			)
BEGIN
	SELECT @iconid=13	
	RETURN 0
END

IF EXISTS (SELECT V.ObjID
			FROM dbo.ViewHierarchy V (NOLOCK), dbo.Object O (NOLOCK)
			WHERE V.ViewID = @viewid
			AND V.ObjID = O.ObjID
			AND O.TypeID=16	
			AND V.Status & 0x08000000=0
			AND O.Status & 0x08000000=0
			)
BEGIN
	SELECT @iconid=32	
	RETURN 0
END

EXEC @rc = dbo.get_viewiconid @viewid, @rootobjid, @iconid out
IF (@rc <> 0)
BEGIN
  RAISERROR('GetViewIconID: failed to get iconid for viewid %d',18,-1,@viewid)
  RETURN -1
END
RETURN 0


GO


