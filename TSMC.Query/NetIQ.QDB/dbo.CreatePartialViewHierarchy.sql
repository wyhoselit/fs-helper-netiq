IF OBJECT_ID ( 'dbo.CreatePartialViewHierarchy', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreatePartialViewHierarchy]
GO


CREATE PROCEDURE [dbo].[CreatePartialViewHierarchy]
	@objid int, @viewid int = NULL
WITH ENCRYPTION
AS
SET NOCOUNT ON




CREATE TABLE #temp_vh (
	ObjID int NOT NULL
)
IF (@@ERROR<>0)
BEGIN

	RETURN -1
END
CREATE TABLE #temp_vh2 (
	ObjID int NOT NULL
)
IF (@@ERROR<>0)
BEGIN

	RETURN -1
END

IF (@viewid IS NOT NULL)

	GOTO populateMachine

SELECT @viewid = ViewID 
 FROM dbo.ViewHierarchy 
  WHERE ObjID = @objid
  AND Status&0x08000000 = 0
IF (@@ERROR<>0) OR (@@ROWCOUNT<>1)
BEGIN

	RETURN -1
END


DECLARE @viewobjid int
SELECT @viewobjid = RootObjID
 FROM dbo.Views
  WHERE ViewID = @viewid
IF (@@ERROR<>0)
BEGIN

	RETURN -1
END
populateMachine:

IF (@objid = @viewobjid) 
BEGIN
	INSERT #tmp_ViewHierarchy (ViewID, ObjID, ParentObjID, IconID, ModificationTime, Status, Platform,
		RootMachineObjID, RootSrvObjID, TypeID)
	 SELECT DISTINCT VH.ViewID, VH.ObjID, VH.ParentObjID, VH.IconID, VH.ModificationTime, VH.Status, O.Platform, 
		O.RootMachineObjID, O.RootSrvObjID, O.TypeID
	  FROM dbo.ViewHierarchy VH (NOLOCK), dbo.Object O (NOLOCK)
	   WHERE VH.ViewID = @viewid
	   AND VH.Status & 0x08000000 = 0
	   AND VH.ObjID = O.ObjID
	IF (@@ERROR<>0)
	BEGIN

		RETURN -1
	END
END
ELSE
BEGIN
	INSERT #tmp_ViewHierarchy (ViewID, ObjID, ParentObjID, IconID, ModificationTime, Status, Platform)
	 SELECT VH.ViewID, VH.ObjID, VH.ParentObjID, VH.IconID, VH.ModificationTime, VH.Status, 0 
	  FROM dbo.ViewHierarchy VH (NOLOCK)
	   WHERE VH.ObjID = @objid
	   AND VH.ViewID = @viewid  
	   AND VH.Status&0x08000000 = 0
	IF (@@ERROR<>0)
	BEGIN

		RETURN -1
	END
	INSERT #temp_vh (ObjID)
	 VALUES (@objid)
	IF (@@ERROR<>0)
	BEGIN

		RETURN -1
	END
	WHILE (1=1)
	BEGIN
		TRUNCATE TABLE #temp_vh2
		IF (@@ERROR<>0)
		BEGIN

			RETURN -1
		END
		INSERT #temp_vh2 (ObjID) SELECT ObjID FROM #temp_vh
		IF (@@ERROR<>0)
		BEGIN

			RETURN -1
		END
		TRUNCATE TABLE #temp_vh
		IF (@@ERROR<>0)
		BEGIN

			RETURN -1
		END
		INSERT #temp_vh (ObjID) 
		 SELECT VH.ObjID 
		  FROM dbo.ViewHierarchy VH (NOLOCK), #temp_vh2 T
		   WHERE VH.ParentObjID = T.ObjID
		   AND VH.ViewID = @viewid
		   AND VH.Status&0x08000000 = 0
		IF (@@ERROR<>0)
		BEGIN

			RETURN -1
		END

		IF NOT EXISTS (SELECT ObjID FROM #temp_vh)
			GOTO nomorechildren

		INSERT #tmp_ViewHierarchy (ViewID, ObjID, ParentObjID, IconID, ModificationTime, Status, Platform)
		 SELECT DISTINCT VH.ViewID, VH.ObjID, VH.ParentObjID, VH.IconID, VH.ModificationTime, VH.Status, 0 
		  FROM dbo.ViewHierarchy VH (NOLOCK), #temp_vh T
		   WHERE VH.ObjID = T.ObjID
		   AND VH.ViewID = @viewid
		   AND VH.Status&0x08000000 = 0
		IF (@@ERROR<>0)
		BEGIN

			RETURN -1
		END
	END


nomorechildren:

	UPDATE #tmp_ViewHierarchy
	 SET RootMachineObjID = O.RootMachineObjID, 
	     RootSrvObjID = O.RootSrvObjID, 
	     TypeID = O.TypeID,
	     Platform = O.Platform
	  FROM #tmp_ViewHierarchy V, dbo.Object O (NOLOCK)
	   WHERE V.ObjID = O.ObjID
	IF (@@ERROR<>0)
	BEGIN

		RETURN -1
	END
END

DELETE #tmp_ViewHierarchy
 WHERE RootMachineObjID IS NULL
 OR RootMachineObjID NOT IN (SELECT MCMachineObjID FROM dbo.MCVersLang (NOLOCK))
IF (@@ERROR<>0)
BEGIN

	RETURN -1
END
RETURN 0


GO


