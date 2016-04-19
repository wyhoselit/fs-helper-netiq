IF OBJECT_ID ( 'dbo.FetchViewObject', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchViewObject]
GO


CREATE PROCEDURE [dbo].[FetchViewObject]
	@viewid int,
	@modifiedtime int,
	@rootsrvobjid int = NULL
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @rc int, @typeid int
DECLARE @stime int, @pidx int

exec master..nqp_sp_try 'FetchViewObject', @pidx output, @stime output
IF (@@microsoftversion = 406271) SET FORCEPLAN ON

IF (@rootsrvobjid IS NOT NULL)
BEGIN
	SELECT @typeid=TypeID FROM dbo.Object WITH (NOLOCK) WHERE ObjID=@rootsrvobjid AND Status&0x08000000=0
	IF (@@ROWCOUNT<>1 OR @typeid=1)
	BEGIN
		RAISERROR('FetchViewObject: invalid rootsrvobjid %d',18,-1,@rootsrvobjid)
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
END

IF (@modifiedtime > 0)
BEGIN
	IF (@rootsrvobjid IS NULL)
		SELECT V.ObjID, V.ParentObjID, O.TypeID, V.IconID, 
			O.C1EventCount, O.C2EventCount, O.C3EventCount, O.C4EventCount,
			O.JobCount, O.RootMachineObjID, O.Status,O.Platform,O.ModificationTime,
			CASE M.VersID WHEN NULL THEN 0 ELSE M.VersID END VersID, O.RootSrvObjID, O.Name,
                        Header1, String1, Header2, String2, Header3, String3, Header4, String4, Header5, String5, 
			Header6, String6, Header7, String7, Header8, String8
			, dbo.GetAgentVersionByMachineObjID (O.RootMachineObjID)  			
                FROM dbo.ViewHierarchy V (NOLOCK) JOIN dbo.Object O WITH (NOLOCK, index=Object_ModificationTime_idx) ON V.ObjID = O.ObjID 
		     JOIN dbo.ObjectType T WITH (NOLOCK) ON O.TypeID=T.TypeID 
                     LEFT JOIN dbo.MCVersLang M WITH (NOLOCK)  ON O.RootMachineObjID = M.MCMachineObjID
			WHERE V.ViewID = @viewid
			AND V.Status & 0x08000000 = 0
			AND O.Status & 0x08000000 = 0
			AND O.ModificationTime > @modifiedtime
			ORDER BY V.ObjID
	ELSE
	BEGIN
		IF (@typeid IN (SELECT TypeID From fnListAllMachineType(0)))

			SELECT V.ObjID, V.ParentObjID, O.TypeID, V.IconID, 
				O.C1EventCount, O.C2EventCount, O.C3EventCount, O.C4EventCount,
				O.JobCount, O.RootMachineObjID, O.Status,O.Platform,O.ModificationTime,
				CASE M.VersID WHEN NULL THEN 0 ELSE M.VersID END VersID, O.RootSrvObjID, O.Name,
                                Header1, String1, Header2, String2, Header3, String3, Header4, String4, Header5, String5, 
			        Header6, String6, Header7, String7, Header8, String8
				, dbo.GetAgentVersionByMachineObjID (O.RootMachineObjID)  
				FROM dbo.ViewHierarchy V WITH (NOLOCK) JOIN dbo.Object O WITH (NOLOCK, index=Object_ModificationTime_idx) ON V.ObjID = O.ObjID 
    				     JOIN dbo.ObjectType T WITH (NOLOCK) ON O.TypeID=T.TypeID 
                                LEFT JOIN dbo.MCVersLang M WITH (NOLOCK) ON O.RootMachineObjID = M.MCMachineObjID
				WHERE V.ViewID = @viewid				
				AND O.RootMachineObjID = @rootsrvobjid		
				AND V.Status & 0x08000000 = 0
				AND O.Status & 0x08000000 = 0
				AND O.ModificationTime > @modifiedtime
				ORDER BY V.ObjID		
		ELSE
			SELECT V.ObjID, V.ParentObjID, O.TypeID, V.IconID, 
				O.C1EventCount, O.C2EventCount, O.C3EventCount, O.C4EventCount,
				O.JobCount, O.RootMachineObjID, O.Status,O.Platform, O.ModificationTime,
				CASE M.VersID WHEN NULL THEN 0 ELSE M.VersID END VersID, O.RootSrvObjID, O.Name,
                                Header1, String1, Header2, String2, Header3, String3, Header4, String4, Header5, String5, 
			        Header6, String6, Header7, String7, Header8, String8
				, dbo.GetAgentVersionByMachineObjID (O.RootMachineObjID)  
				FROM dbo.ViewHierarchy V WITH (NOLOCK) JOIN dbo.Object O WITH (NOLOCK, index=Object_ModificationTime_idx) ON V.ObjID = O.ObjID
				     JOIN dbo.ObjectType T WITH (NOLOCK) ON O.TypeID=T.TypeID 
                                LEFT JOIN dbo.MCVersLang M WITH (NOLOCK) ON O.RootMachineObjID = M.MCMachineObjID
				WHERE V.ViewID = @viewid
				AND O.RootSrvObjID = @rootsrvobjid
				AND V.Status & 0x08000000 = 0
				AND O.Status & 0x08000000 = 0
				AND O.ModificationTime > @modifiedtime
				ORDER BY V.ObjID	
	END
END
ELSE
BEGIN
	IF (@rootsrvobjid IS NULL)
		SELECT V.ObjID, V.ParentObjID, O.TypeID, V.IconID, 
			O.C1EventCount, O.C2EventCount, O.C3EventCount, O.C4EventCount,
			O.JobCount, O.RootMachineObjID, O.Status, O.Platform, O.ModificationTime, 
			CASE M.VersID WHEN NULL THEN 0 ELSE M.VersID END VersID, O.RootSrvObjID, O.Name,
                        Header1, String1, Header2, String2, Header3, String3, Header4, String4, Header5, String5, 
			Header6, String6, Header7, String7, Header8, String8
			, dbo.GetAgentVersionByMachineObjID (O.RootMachineObjID)  
			FROM dbo.ViewHierarchy V WITH (NOLOCK) JOIN dbo.Object O WITH (NOLOCK) ON V.ObjID = O.ObjID
			JOIN dbo.ObjectType T WITH (NOLOCK) ON O.TypeID=T.TypeID 
                        LEFT JOIN dbo.MCVersLang M WITH (NOLOCK) ON O.RootMachineObjID = M.MCMachineObjID
			WHERE V.ViewID = @viewid
			AND V.Status & 0x08000000 = 0
			AND O.Status & 0x08000000 = 0
			ORDER BY V.ObjID
	ELSE
	BEGIN
		IF (@typeid IN (SELECT TypeID From fnListAllMachineType(0)))

			SELECT V.ObjID, V.ParentObjID, O.TypeID, V.IconID, 
				O.C1EventCount, O.C2EventCount, O.C3EventCount, O.C4EventCount,
				O.JobCount, O.RootMachineObjID, O.Status,O.Platform,O.ModificationTime, 
				CASE M.VersID WHEN NULL THEN 0 ELSE M.VersID END VersID, O.RootSrvObjID, O.Name,
                                Header1, String1, Header2, String2, Header3, String3, Header4, String4, Header5, String5, 
			        Header6, String6, Header7, String7, Header8, String8
				, dbo.GetAgentVersionByMachineObjID (O.RootMachineObjID)  
				FROM dbo.ViewHierarchy V WITH (NOLOCK) JOIN dbo.Object O WITH (NOLOCK) ON V.ObjID = O.ObjID 
     				JOIN dbo.ObjectType T WITH (NOLOCK) ON O.TypeID=T.TypeID
                                LEFT JOIN dbo.MCVersLang M WITH (NOLOCK) ON O.RootMachineObjID = M.MCMachineObjID
				WHERE V.ViewID = @viewid				
				AND O.RootMachineObjID=@rootsrvobjid
				AND V.Status & 0x08000000 = 0
				AND O.Status & 0x08000000 = 0
				ORDER BY V.ObjID
		ELSE
			SELECT V.ObjID, V.ParentObjID, O.TypeID, V.IconID, 
				O.C1EventCount, O.C2EventCount, O.C3EventCount, O.C4EventCount,
				O.JobCount, O.RootMachineObjID, O.Status, O.Platform, O.ModificationTime, 
				CASE M.VersID WHEN NULL THEN 0 ELSE M.VersID END VersID, O.RootSrvObjID, O.Name,
                                Header1, String1, Header2, String2, Header3, String3, Header4, String4, Header5, String5, 
			        Header6, String6, Header7, String7, Header8, String8
				, dbo.GetAgentVersionByMachineObjID (O.RootMachineObjID)  
				FROM dbo.ViewHierarchy V WITH (NOLOCK) JOIN dbo.Object O WITH (NOLOCK) ON V.ObjID = O.ObjID 
   				     JOIN dbo.ObjectType T WITH (NOLOCK) ON O.TypeID=T.TypeID
                                LEFT JOIN dbo.MCVersLang M WITH (NOLOCK) ON O.RootMachineObjID = M.MCMachineObjID 
				WHERE V.ViewID = @viewid				
				AND O.RootSrvObjID=@rootsrvobjid
				AND V.Status & 0x08000000 = 0
				AND O.Status & 0x08000000 = 0
				ORDER BY V.ObjID
	END
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


