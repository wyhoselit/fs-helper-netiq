IF OBJECT_ID ( 'dbo.GetSrvObject', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetSrvObject]
GO


CREATE PROCEDURE [dbo].[GetSrvObject]
	@viewid int,
	@rootsrvobjid int
WITH ENCRYPTION
AS

IF NOT EXISTS (SELECT ViewID FROM dbo.ViewHierarchy (NOLOCK) WHERE ViewID=@viewid AND ObjID=@rootsrvobjid AND Status&0x08000000=0)
BEGIN
	RAISERROR('GetSrvObject: invalid viewid %d or rootsrvobjid %d',18,-1,@viewid,@rootsrvobjid)
	RETURN -1
END

IF (SELECT TypeID FROM dbo.Object (NOLOCK) WHERE ObjID=@rootsrvobjid AND Status&0x08000000=0) <= 1
BEGIN
	RAISERROR('GetSrvObject: rootsrvobjid %d is a generic server object',18,-1,@rootsrvobjid)
	RETURN -1
END

SELECT O.ObjID, V.ParentObjID, O.TypeID, V.IconID, O.Name, CASE M.VersID WHEN NULL THEN 0 ELSE M.VersID END VersID, O.RootMachineObjID, O.Status, O.Platform
	FROM dbo.Object O WITH (NOLOCK) JOIN dbo.ViewHierarchy V WITH (NOLOCK) ON O.ObjID=V.ObjID
        LEFT JOIN dbo.MCVersLang M WITH (NOLOCK) ON O.RootMachineObjID = M.MCMachineObjID
	WHERE O.RootSrvObjID=@rootsrvobjid
	AND V.ViewID=@viewid	
	AND O.Status&0x08000000=0
	AND V.Status&0x08000000=0	
	ORDER BY O.ObjID
RETURN 0


GO


