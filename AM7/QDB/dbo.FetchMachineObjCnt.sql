IF OBJECT_ID ( 'dbo.FetchMachineObjCnt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchMachineObjCnt]
GO


CREATE PROCEDURE [dbo].[FetchMachineObjCnt] 
	@mt int
WITH ENCRYPTION
AS
DECLARE @rc int
IF (@mt < (SELECT ins_upt FROM dbo.modtime WITH (NOLOCK) WHERE tabid=3)) 
	IF (@mt = 0)
		SELECT @rc = COUNT(A.ObjID)
			FROM dbo.Object A WITH (NOLOCK) LEFT JOIN dbo.MCVersLang B WITH (NOLOCK)ON A.ObjID = B.MCMachineObjID 
                         JOIN dbo.ViewHierarchy V WITH (NOLOCK) ON A.ObjID = V.ObjID
			WHERE A.TypeID IN (SELECT TypeID From fnListAllMachineType(0))

   			AND V.ViewID = 0 
			AND A.Status&0x08000000=0
			AND V.Status&0x08000000=0
	ELSE
		SELECT @rc=COUNT(A.ObjID)
			FROM dbo.Object A WITH (NOLOCK, index=Object_ModificationTime_idx)LEFT JOIN dbo.MCVersLang B WITH (NOLOCK) ON A.ObjID = B.MCMachineObjID 
                        JOIN dbo.ViewHierarchy V (NOLOCK) ON A.ObjID = V.ObjID
			WHERE A.ModificationTime > @mt 
			AND A.TypeID IN (SELECT TypeID From fnListAllMachineType(0))

 			AND V.ViewID = 0 
ELSE
	SELECT @rc = 0
RETURN @rc


GO


