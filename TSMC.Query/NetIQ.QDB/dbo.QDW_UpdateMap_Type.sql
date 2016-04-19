IF OBJECT_ID ( 'dbo.QDW_UpdateMap_Type', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[QDW_UpdateMap_Type]
GO


CREATE PROCEDURE [dbo].[QDW_UpdateMap_Type]
WITH ENCRYPTION
AS

IF EXISTS (SELECT VirtualKSID FROM dbo.VirtualKS WHERE VirtualKSID not in (SELECT VirtualKSID FROM dbo.QDW_VKSObjectApp))
BEGIN
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('QDW_UpdateMap_Type: failed in IF EXISTS (SELECT VirtualKSID FROM dbo.VirtualKS WHERE...',18,-1)
		RETURN -1
	END
	GOTO MakeNewEntries
END
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('QDW_UpdateMap_Type: failed in IF EXISTS (SELECT VirtualKSID FROM dbo.VirtualKS WHERE...',18,-1)
	RETURN -1
END


CREATE TABLE #tmpType (
	TypeID int NOT NULL,
	TypeName varchar(128) NULL
)
DECLARE @objMT int
exec dbo.QDW_FetchEndModTime 'Object', @objMT OUTPUT
IF (@objMT = 2000000000) 
	GOTO MakeNewEntries

INSERT #tmpType (TypeID)
 SELECT DISTINCT TypeID 
  FROM dbo.Object 
   WHERE ModificationTime >= @objMT 

UPDATE #tmpType
 SET TypeName = B.Name
  FROM #tmpType A, dbo.ObjectType B
   WHERE A.TypeID = B.TypeID

DELETE #tmpType
 FROM #tmpType A, dbo.QDW_Map_TypeLeafLevel B
  WHERE A.TypeName = B.TypeName
  OR A.TypeName = B.ParentTypeName

DELETE #tmpType
 FROM #tmpType A, dbo.QDW_Map_TypeObjectApp B
  WHERE A.TypeName = B.TypeName
  OR A.TypeName = B.ParentTypeName

IF EXISTS (SELECT * FROM #tmpType)
	GOTO MakeNewEntries
ELSE
	RETURN 0

MakeNewEntries:

DELETE dbo.QDW_Map_TypeLeafLevel
DELETE dbo.QDW_Map_TypeObjectApp

DECLARE @modtime int
SELECT @modtime = MAX(ins_upt) FROM dbo.modtime WHERE tabid in (3,6,7)  





UPDATE dbo.QDW_DTSModTime SET EndModTime = @modtime WHERE tabid IN (883, 884)

CREATE TABLE #tmp1
( ViewID int, TypeName varchar(255), ParentTypeName varchar(255))
CREATE TABLE #tmp2
( ViewID int, TypeName varchar(255), ParentTypeName varchar(255))
CREATE TABLE #applevel
( TypeName varchar(255), ApplicationLevel varchar(255))
CREATE TABLE #leaflevel
( ParentTypeName varchar(255), TypeName varchar(255), ApplicationLevel varchar(255), LeafLevel varchar(255))
CREATE TABLE #typemapping
( ParentTypeName varchar(255), TypeName varchar(255))

INSERT	#tmp1 (ViewID, TypeName, ParentTypeName)
SELECT	DISTINCT A.ViewID, D.Name TypeName, E.Name ParentTypeName 
FROM	dbo.ViewHierarchy A (NOLOCK), dbo.Object B (NOLOCK), 
	dbo.Object C (NOLOCK), dbo.ObjectType D (NOLOCK), dbo.ObjectType E (NOLOCK)
WHERE	ViewID <>0
AND	A.ObjID = B.ObjID
AND	A.ParentObjID = C.ObjID
AND	B.TypeID = D.TypeID
AND 	C.TypeID = E.TypeID
AND	D.Name LIKE '%[_]%'
AND	E.Name LIKE '%[_]%'

INSERT	#applevel (TypeName, ApplicationLevel)
SELECT	TypeName, SUBSTRING(TypeName, 1, CHARINDEX ('_', TypeName)-1) ApplicationLevel
FROM 	#tmp1 
WHERE	ParentTypeName = 'NT_GenericFolder'

DELETE #tmp1 WHERE ParentTypeName = 'NT_GenericFolder'

INSERT	#leaflevel (ParentTypeName, TypeName, ApplicationLevel, LeafLevel)
SELECT	A.TypeName ParentTypeName, B.TypeName, A. ApplicationLevel, 
	SUBSTRING(B.TypeName, CHARINDEX ('_', B.TypeName)+1, 255)  LeafLevel
FROM 	#applevel A, #tmp1 B
WHERE	A.TypeName = B.ParentTypeName

INSERT	#leaflevel (ParentTypeName, TypeName, ApplicationLevel, LeafLevel)
SELECT	TypeName, TypeName, ApplicationLevel, ApplicationLevel + ' General'
FROM 	#applevel

INSERT	#tmp2 (ViewID, TypeName, ParentTypeName)
SELECT	ViewID, TypeName, ParentTypeName 
FROM	#tmp1

DELETE	#tmp2 FROM #tmp2 A, #leaflevel B WHERE A.TypeName = B.TypeName

INSERT	#typemapping (ParentTypeName, TypeName)
SELECT	A.ParentTypeName, A.TypeName
FROM 	#tmp2 A, #leaflevel B 
WHERE 	A.ParentTypeName = B.TypeName

DELETE	#tmp2 
FROM 	#tmp2 A, #typemapping B 
WHERE 	A.TypeName = B.TypeName

DECLARE @counter INT
SELECT @counter = COUNT(*) FROM #tmp2
DECLARE @counter2 INT
WHILE (@counter > 0)
BEGIN
	UPDATE	#tmp2
	SET 	ParentTypeName = B.ParentTypeName
	FROM 	#tmp2 A, #typemapping B
	WHERE 	A.ParentTypeName = B.TypeName

	INSERT	#typemapping (ParentTypeName, TypeName)
	SELECT	A.ParentTypeName, A.TypeName FROM #tmp2 A, #leaflevel B Where A.ParentTypeName = B.TypeName

	SELECT @counter2 = COUNT(*) FROM #tmp2
	DELETE	#tmp2 FROM #tmp2 A, #typemapping B WHERE A.TypeName = B.TypeName
	SELECT @counter = COUNT(*) FROM #tmp2
	if (@counter = @counter2)
		break
END





INSERT dbo.QDW_Map_TypeLeafLevel (ParentTypeName, TypeName)
 SELECT DISTINCT ParentTypeName, TypeName FROM #typemapping

DELETE #leaflevel WHERE TypeName = 'NT_GenericFolder' AND LeafLevel = 'Generic'

INSERT dbo.QDW_Map_TypeObjectApp (ParentTypeName, TypeName, ApplicationLevel, LeafLevel)
 SELECT DISTINCT ParentTypeName, TypeName, ApplicationLevel, LeafLevel FROM #leaflevel


CREATE TABLE #serverType (
	ObjID int NOT NULL,
	TypeName varchar(255) NOT NULL,
	TypeID int NOT NULL
)
CREATE TABLE #types (
	ParentTypeName varchar(255) NULL,
	ParentTypeID int NULL,
	TypeName varchar(255) NOT NULL,
	TypeID int NOT NULL
)
INSERT #serverType (ObjID, TypeName, TypeID)
 SELECT DISTINCT S.SrvObjID, T.Name, T.TypeID
  FROM dbo.ViewServerObject S, dbo.Object O, dbo.ObjectType T
   WHERE S.SrvObjID = O.ObjID
   AND O.TypeID = T.TypeID
   AND T.Name NOT IN (SELECT ParentTypeName FROM dbo.QDW_Map_TypeObjectApp)

INSERT dbo.QDW_Map_TypeObjectApp (ParentTypeName, TypeName, ApplicationLevel, LeafLevel)
 SELECT DISTINCT TypeName, TypeName, TypeName, TypeName + ' General'
  FROM #serverType

INSERT dbo.QDW_Map_TypeObjectApp (ParentTypeName, TypeName, ApplicationLevel, LeafLevel)
 SELECT DISTINCT A.TypeName, T.Name, A.TypeName, T.Name
  FROM #serverType A, dbo.ViewHierarchy V, dbo.Object O, dbo.ObjectType T
   WHERE A.ObjID = V.ParentObjID
   AND V.ObjID = O.ObjID
   AND O.TypeID = T.TypeID

INSERT #types (ParentTypeName, ParentTypeID, TypeName, TypeID)
 SELECT DISTINCT T2.Name, T2.TypeID, T1.Name, T1.TypeID
  FROM #serverType A, dbo.Object O1, dbo.ObjectType T1, dbo.ViewHierarchy V, dbo.Object O2, dbo.ObjectType T2
   WHERE O1.RootSrvObjID = A.ObjID
   AND O1.TypeID = T1.TypeID
   AND O1.RootSrvObjID <> O1.ObjID  
   AND O1.ObjID = V.ObjID
   AND V.ParentObjID = O2.ObjID
   AND O2.TypeID = T2.TypeID

DELETE #types
 FROM #types A, dbo.QDW_Map_TypeObjectApp B
  WHERE A.TypeName = B.TypeName
DECLARE @rowcount int, @error int
WHILE (1=1)
BEGIN
	UPDATE A
	 SET ParentTypeName = B.ParentTypeName,
	     ParentTypeID = B.ParentTypeID
	  FROM #types A, #types B
	   WHERE A.ParentTypeID = B.TypeID
	SELECT @rowcount = @@ROWCOUNT, @error = @@ERROR
	IF (@rowcount = 0) OR (@error = 0)
		BREAK
END

DELETE #types
 WHERE ParentTypeName NOT IN (SELECT TypeName FROM dbo.QDW_Map_TypeObjectApp)


INSERT dbo.QDW_Map_TypeLeafLevel (ParentTypeName, TypeName)
 SELECT DISTINCT ParentTypeName, TypeName
  FROM #types

EXEC dbo.QDW_InsertVKSObjectApp



GO


