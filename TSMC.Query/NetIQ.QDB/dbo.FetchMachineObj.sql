IF OBJECT_ID ( 'dbo.FetchMachineObj', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchMachineObj]
GO


CREATE PROCEDURE [dbo].[FetchMachineObj]
	@mt int
WITH ENCRYPTION
AS
IF (@mt = 0)
	SELECT A.ObjID, A.Name, A.Status, A.Platform, CASE WHEN B.VersID IS NULL THEN 0 ELSE B.VersID END, V.IconID, A.ModificationTime
		, dbo.GetAgentVersionByMachineObjID (A.RootMachineObjID)  
		FROM dbo.Object A WITH (NOLOCK) LEFT JOIN dbo.MCVersLang B WITH (NOLOCK) ON A.ObjID = B.MCMachineObjID 
                     JOIN dbo.ViewHierarchy V WITH (NOLOCK) ON A.ObjID = V.ObjID
		WHERE A.TypeID IN (SELECT TypeID From fnListAllMachineType(0))

   		AND V.ViewID = 0 
		AND A.Status&0x08000000=0
		AND V.Status&0x08000000=0
		ORDER BY A.ObjID
ELSE
	SELECT A.ObjID, A.Name, A.Status, A.Platform, CASE WHEN B.VersID IS NULL THEN 0 ELSE B.VersID END, V.IconID, A.ModificationTime
		, dbo.GetAgentVersionByMachineObjID (A.RootMachineObjID)  
		FROM dbo.Object A WITH (NOLOCK, index=Object_ModificationTime_idx) LEFT JOIN dbo.MCVersLang B WITH (NOLOCK) ON A.ObjID = B.MCMachineObjID 
                JOIN dbo.ViewHierarchy V WITH (NOLOCK) ON A.ObjID = V.ObjID
		WHERE A.ModificationTime > @mt 		
		AND A.TypeID IN (SELECT TypeID From fnListAllMachineType(0))

		AND V.ViewID = 0 
		ORDER BY A.ObjID


GO


