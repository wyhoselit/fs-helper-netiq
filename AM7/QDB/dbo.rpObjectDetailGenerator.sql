IF OBJECT_ID ( 'dbo.rpObjectDetailGenerator', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[rpObjectDetailGenerator]
GO


CREATE PROCEDURE [dbo].[rpObjectDetailGenerator]
	@objid int = 0
WITH ENCRYPTION
AS
SET NOCOUNT ON
	DECLARE @w_objid int, @w_parentobjid int, @counter int, @parentobjid int, @rc int

	CREATE TABLE #w_VH1 (	
		ObjID		int NOT NULL,
		ParentObjID	int NULL)

	CREATE TABLE #w_VH2 (	
		ObjID		int NOT NULL,
		ParentObjID	int NULL)

	CREATE TABLE #w_rpObjectDetail (
		ObjID			int NOT NULL ,
		ParentObjID		int NULL ,
		ObjName 		varchar (128) NULL ,
		TypeID 			int NULL ,
		TypeName 		varchar (40) NULL ,
		RootMachineObjID 	int  NULL ,
		String1 		varchar (128) NULL ,
		String2 		varchar (128) NULL ,
		String3 		varchar (128) NULL ,
		String4 		varchar (128) NULL ,
		String5 		varchar (128) NULL ,
		String6 		varchar (128) NULL ,
		String7 		varchar (128) NULL ,
		String8 		varchar (128) NULL ,
		Header1 		varchar (40)  NULL ,
		Header2 		varchar (40)  NULL ,
		Header3 		varchar (40)  NULL ,
		Header4 		varchar (40)  NULL ,
		Header5 		varchar (40)  NULL ,
		Header6 		varchar (40)  NULL ,
		Header7 		varchar (40)  NULL ,
		Header8 		varchar (40)  NULL )

	CREATE TABLE #main_rpObjectDetail (
		idRpObjDetail 		int NULL ,
		ObjID			int NOT NULL ,
		ParentObjID		int NULL ,
		ObjName			varchar (128) NULL ,
		TypeID			int NULL ,
		TypeName		varchar (40) NULL ,
		RootMachineObjID	int  NULL ,
		String1			varchar (128) NULL ,
		String2			varchar (128) NULL ,
		String3			varchar (128) NULL ,
		String4			varchar (128) NULL ,
		String5			varchar (128) NULL ,
		String6 		varchar (128) NULL ,
		String7 		varchar (128) NULL ,
		String8 		varchar (128) NULL ,
		Header1 		varchar (40)  NULL ,
		Header2 		varchar (40)  NULL ,
		Header3 		varchar (40)  NULL ,
		Header4 		varchar (40)  NULL ,
		Header5 		varchar (40)  NULL ,
		Header6 		varchar (40)  NULL ,
		Header7 		varchar (40)  NULL ,
		Header8 		varchar (40)  NULL )

	SELECT @rc = 1 FROM #main_rpObjectDetail

	DELETE #main_rpObjectDetail

	INSERT #w_VH1 (ObjID)
	VALUES (@objid)

	WHILE EXISTS (SELECT ObjID FROM #w_VH1)
	BEGIN
		DELETE	#w_VH2

		INSERT	#w_VH2
			(ObjID, ParentObjID)
		SELECT	DISTINCT A.ObjID,
			A.ParentObjID 
		FROM	dbo.ViewHierarchy A (NOLOCK),
			#w_VH1 B
		WHERE	A.ParentObjID = B.ObjID
		AND	(A.Status & 0x08000000) = 0

		INSERT	#w_rpObjectDetail
			(ObjID, ParentObjID) 

		SELECT	A.ObjID, A.ParentObjID 

		FROM	#w_VH1 A 

		DELETE	#w_VH1

		INSERT	#w_VH1
			(ObjID, ParentObjID)
		SELECT	ObjID, ParentObjID
		FROM	#w_VH2
	END

	UPDATE	#w_rpObjectDetail
	SET	ObjName = B.Name,
		TypeID = B.TypeID,
		RootMachineObjID = B.RootMachineObjID,
		String1 = B.String1,
		String2 = B.String2,
		String3 = B.String3,
		String4 = B.String4,
		String5 = B.String5,
		String6 = B.String6,
		String7 = B.String7,
		String8 = B.String8,
		TypeName = C.Name,
		Header1 = C.Header1,
		Header2 = C.Header2,
		Header3 = C.Header3,
		Header4 = C.Header4,
		Header5 = C.Header5,
		Header6 = C.Header6,
		Header7 = C.Header7,
		Header8 = C.Header8
	FROM	#w_rpObjectDetail A,
		dbo.Object B (NOLOCK),
		dbo.ObjectType C (NOLOCK)
	WHERE	A.ObjID = B.ObjID
	AND	B.TypeID = C.TypeID
	AND	(B.Status & 0x08000000) = 0

	SET @counter = 0

	EXEC dbo.rpObjectDetailGeneratorSub @objid OUTPUT, @parentobjid OUTPUT, @counter OUTPUT

	UPDATE	#main_rpObjectDetail 
	SET	Header1 = NULL,
		Header2 = NULL,
		Header3 = NULL,
		Header4 = NULL,
		Header5 = NULL,
		Header6 = NULL,
		Header7 = NULL,
		Header8 = NULL
	FROM	#main_rpObjectDetail 
	WHERE	String1 IS NULL

	SELECT	idRpObjDetail 		,
		ObjID			,
		ParentObjID		,
		ObjName			,
		TypeID			,
		TypeName		,
		RootMachineObjID	,
		String1			,
		String2			,
		String3			,
		String4			,
		String5			,
		String6 		,
		String7 		,
		String8 		,
		Header1 		,
		Header2 		,
		Header3 		,
		Header4 		,
		Header5 		,
		Header6 		,
		Header7 		,
		Header8
	FROM	#main_rpObjectDetail
	ORDER BY
		idRpObjDetail

	RETURN 0



GO


