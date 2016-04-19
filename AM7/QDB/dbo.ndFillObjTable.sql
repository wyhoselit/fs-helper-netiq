IF OBJECT_ID ( 'dbo.ndFillObjTable', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[ndFillObjTable]
GO


CREATE PROCEDURE dbo.ndFillObjTable
	@viewname		VARCHAR(20),
	@jobid			INT,					
	@version		VARCHAR(255),
	@rootsrvobjid	INT			OUTPUT,		
	@mobjid			INT			= NULL		
WITH ENCRYPTION
AS
BEGIN
	SET	NOCOUNT ON
	DECLARE	@mt				INT, 
			@rc				INT, 
			@viewid			INT, 
			@viewroot		INT, 
			@parentobjid	INT, 
			@ndid			INT, 
			@rootobjid		INT, 
			@level			INT,
			@jobstatus		INT, 
			@ntdisc			INT, 
			@machineobjid	INT,
			@machinename	VARCHAR(128), 
			@lastobjid		INT, 
			@msremain		INT, 
			@mslist			VARCHAR(255),
			@objid			INT, 
			@name			VARCHAR(128),
			@typeid			INT,
			@p_name			VARCHAR(128),
			@p_typeid		INT, 
			@disctime		INT, 
			@str1			VARCHAR(128), 
			@str2			VARCHAR(128), 
			@str3			VARCHAR(128), 
			@str4			VARCHAR(128), 
			@str5			VARCHAR(128), 
			@str6			VARCHAR(128), 
			@str7			VARCHAR(128), 
			@str8			VARCHAR(128),
			@iconid			INT,
			@xname			VARCHAR(128),
			@xtypeid		INT, 
			@p_xname		VARCHAR(128), 
			@p_objpath		VARCHAR(3000), 
			@p_xtypeid		INT,
			@stime			INT, 
			@pidx			INT,
			@resetdisc		INT,
			@min_ndid		INT, 
			@seed			INT, 
			@prev_val		INT,
			@rowCount		INT,
			@error			INT

	SELECT	@resetdisc	=	1,
			@ntdisc		=	0

	CREATE TABLE #deleteobj (ObjID INT)

	CREATE TABLE #ndNewObj_2 (
			ndid		INT				NOT NULL PRIMARY KEY CLUSTERED,
			objid		INT				NULL,
			name		VARCHAR(128)	NOT NULL,
			typeid		INT				NOT NULL,
			platform	INT				NOT NULL,
			p_name		VARCHAR(128)	NOT NULL,
			p_typeid	INT				NOT NULL,
			disctime	INT				NOT NULL,
			str1		VARCHAR(128)	NULL,
			str2		VARCHAR(128)	NULL,
			str3		VARCHAR(128)	NULL,
			str4		VARCHAR(128)	NULL,
			str5		VARCHAR(128)	NULL,
			str6		VARCHAR(128)	NULL,
			str7		VARCHAR(128)	NULL,
			str8		VARCHAR(128)	NULL,
			typename	VARCHAR(40)		NULL,
			p_typename	VARCHAR(40)		NULL,
			objpath		VARCHAR(255)	NULL,
			objpath2	VARCHAR(255)	NULL,
			iconid		INT				NULL,
			level_no	INT				NULL	)
	
	CREATE TABLE #tmpx (
			ndid	INT, 
			objid	INT)
	
	CREATE TABLE #objpath (
			ndid	INT				NOT NULL,
			objpath VARCHAR(3000)	NULL)
	
	CREATE TABLE #oldobjpath (
			ndid	INT				NOT NULL,
			objpath	VARCHAR(3000)	NULL)
	
	CREATE TABLE #ndOldObj (
			ndid		INT				IDENTITY(1,1), 
			objid		INT, 
			name		VARCHAR(128)	NULL, 
			typeid		INT				NULL,
			p_name		VARCHAR(128)	NULL, 
			p_typeid	INT				NULL, 
			status		INT	)
	
	EXEC master..nq_time @mt output
	EXEC master..nqp_sp_try 'ndFillObjTable', @pidx output, @stime output

	
	SELECT	@jobstatus		=	NULL, 
			@machinename	=	NULL
	IF (@jobid IS NULL)
	BEGIN  
		SELECT	@machineobjid	=	@mobjid, 
				@jobstatus		=	0x0
	END
	ELSE
	BEGIN 
		SELECT	@jobstatus		=	Status,
				@machineobjid	=	MachineObjID 
		FROM	dbo.Job 
		WHERE	JobID	=	@jobid
	END

	IF ((@jobstatus IS NULL) OR (@jobstatus&0x08000000=0x08000000))
	BEGIN
		RAISERROR('ndFillObjTable: invalid jobid %d',18,-1,@jobid)
		GOTO ERROUT1
	END

	SELECT	@machinename	=	Name 
	FROM	dbo.Object 
	WHERE	ObjID	=	@machineobjid 
	AND		TypeID	IN (SELECT TypeID from dbo.fnListAllMachineType(0) )
	AND		Status&0x08000000	=	0
	IF (@@ROWCOUNT<>1)
	BEGIN
		RAISERROR('ndFillObjTable: invalid machineobjid %d',18,-1,@machineobjid)
		GOTO ERROUT1
	END

	INSERT	#ndNewObj_2 (
			ndid, objid, name, typeid, platform, p_name, p_typeid, disctime,	
			str1, str2, str3, str4, str5, str6,	str7, str8,		
			typename, p_typename, objpath, objpath2, iconid, level_no	)
	SELECT	ndid, objid, name, typeid, platform, p_name, p_typeid, disctime, 
			str1, str2, str3, str4, str5, str6, str7, str8, 
			typename, p_typename, objpath, objpath2, iconid, level_no 
	FROM	dbo.ndNewObj WITH (NOLOCK)
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('ndFillObjTable: failed while filling temp table #ndNewObj_2',18,-1)
		GOTO ERROUT1
	END

	IF NOT EXISTS(SELECT TOP 1 1 FROM #ndNewObj_2) 
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('ndFillObjTable: discovery contains nothing',18,-1)
		GOTO ERROUT1	
	END

	

	UPDATE	#ndNewObj_2 
	SET		name	=	@machinename,
			@ntdisc	=	1		
	WHERE	typeid IN (SELECT TypeID from dbo.fnListAllMachineType(0) )
	IF (@@ERROR != 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('ndFillObjTable: failed to update #ndNewObj_2.name',18,-1)
		GOTO ERROUT1	
	END
	
	UPDATE	#ndNewObj_2 
	SET		p_name	=	@machinename 
	WHERE	p_typeid IN (SELECT TypeID from dbo.fnListAllMachineType(0) )
	IF (@@ERROR != 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('ndFillObjTable: failed to update #ndNewObj_2.p_name',18,-1)
		GOTO ERROUT1 
	END

	

	
	IF (@ntdisc	=	1)
	BEGIN
		SELECT	@rootsrvobjid	=	@machineobjid	

		UPDATE	dbo.Object 
		SET		Status	=	Status&0xFFEFFFFF
		WHERE	ObjID	=	@machineobjid
		IF (@@ERROR<>0)
		BEGIN
			EXEC master..nqp_sp_error @pidx
			RAISERROR('ndFillObjTable: failed to reset AUTO_NT_DISCOVERY bit of machine %s',18,-1, @machinename)
			GOTO ERROUT1
		END
	END

	
	EXEC @rc = dbo.CreateView @viewid output, @viewroot output, @viewname, NULL
	IF (@rc <> 0)
	BEGIN 
		RAISERROR('ndFillObjTable: failed to create view %s', 18, -1, @viewname)
		GOTO ERROUT1
	END

	
	SELECT	@rootobjid	=	NULL
	
	SELECT	@min_ndid	=	MIN(ndid) 
	FROM	#ndNewObj_2

	SELECT	@xname		=	name,
			@xtypeid	=	typeid 
    FROM	#ndNewObj_2 
    WHERE	ndid		=	@min_ndid

	SELECT 	@rootobjid	=	H.ObjID 
	FROM	dbo.ViewHierarchy H,
			dbo.Object O  
	WHERE	H.ObjID				=	O.ObjID
	AND		H.ViewID			=	@viewid 
	AND		O.RootMachineObjID	=	@machineobjid 
	AND		O.Name				=	@xname 
	AND		O.TypeID			=	@xtypeid 
	AND		H.Status & 0x08000000 <> 0x08000000 
	AND		O.Status & 0x08000000 <> 0x08000000 

	

	IF (@rootobjid IS NULL)
	BEGIN
		IF (@ntdisc = 1)
		BEGIN
			UPDATE	#ndNewObj_2
			SET		objid	=	@machineobjid
			WHERE	(typeid IN (SELECT TypeID from dbo.fnListAllMachineType(0) ))
			AND		p_typeid	<=	1  
			IF (@@ERROR <> 0)
			BEGIN  
				RAISERROR('ndFillObjTable: failed to update table #ndNewObj_2', 18, -1)
				GOTO ERROUT2
			END
		END
		GOTO ADJOBJ
	END
	
	CREATE TABLE #t (objid INT, lev INT)
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('ndFillObjTable: failed to create temp table #t', 18, -1)  
		GOTO ERROUT2
	END

	
	SELECT @objid = @rootobjid 
	INSERT INTO #t (objid,lev) VALUES (@objid, 1)
	SELECT	@objid	=	@rootobjid,
			@level	=	1
	WHILE @level > 0
	BEGIN
		IF EXISTS (SELECT 1 FROM #t WHERE lev = @level) 
		BEGIN 
			SELECT	@objid	=	objid
			FROM	#t  
			WHERE	lev		=	@level
    
			INSERT #ndOldObj(objid, status) VALUES(@objid, 0)
			
			DELETE 
			FROM	#t
			WHERE	lev		=	@level 
			AND		objid	=	@objid
			
			INSERT	#t (objid, lev)
			SELECT	ObjID, 
					@level+1
			FROM	dbo.ViewHierarchy
			WHERE	ParentObjID	=	@objid 
			AND		ViewID		=	@viewid 
			AND		Status & 0x08000000 <>  0x08000000
			IF @@ROWCOUNT > 0 
				SELECT @level = @level + 1 
		END 
		ELSE
			SELECT @level = @level - 1
	END

	DROP TABLE #t

	
	
	IF EXISTS (SELECT TOP 1 1 FROM #ndNewObj_2 WHERE name = 'File System')
	BEGIN
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('ndFillObjTable: failed in IF EXISTS (SELECT * FROM #ndNewObj_2 WHERE name = ''File System'')',18, -1)
			GOTO ERROUT2
		END
		
		UPDATE	#ndOldObj
		SET		status		=	0,
				name		=	CASE C.Name 
									WHEN 'Disk' THEN 'File System' 
									ELSE C.Name 
								END,
				typeid		=	C.TypeID,
				p_name		=	CASE P.Name 
									WHEN 'Disk' THEN 'File System' 
									ELSE P.Name 
								END,
				p_typeid	=	P.TypeID
		FROM	#ndOldObj			N,
				dbo.ViewHierarchy	V,
                dbo.Object			C,
                dbo.Object			P
        WHERE	V.ViewID		=	@viewid
		AND		N.objid			=	V.ObjID
		AND		N.objid			=	C.ObjID 
		AND		V.ParentObjID	=	P.ObjID
	END
	ELSE
	BEGIN
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('ndFillObjTable: failed in IF EXISTS (SELECT * FROM #ndNewObj_2 WHERE name = ''File System'')',18, -1)
			GOTO ERROUT2

		END
		
		UPDATE	#ndOldObj
		SET		status		=	0, 
				name		=	C.Name,
				typeid		=	C.TypeID,
				p_name		=	P.Name,
				p_typeid	=	P.TypeID
		FROM	#ndOldObj			N,
				dbo.ViewHierarchy	V,
                dbo.Object			C,
                dbo.Object			P
        WHERE	V.ViewID		=	@viewid
		AND		N.objid			=	V.ObjID
		AND		N.objid			=	C.ObjID
		AND		V.ParentObjID	=	P.ObjID
	END
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('ndFillObjTable: failed to update #ndOldObj with info', 18, -1)
		GOTO ERROUT2
	END

	
	INSERT #objpath (ndid) SELECT ndid FROM #ndNewObj_2 ORDER BY ndid
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('ndFillObjTable: failed to insert #objpath from ndNewObj', 18, -1)
		GOTO ERROUT2
	END

	
	SET CONCAT_NULL_YIELDS_NULL OFF 

	CREATE TABLE #n_n (
			ndid		INT NOT NULL PRIMARY KEY  CLUSTERED,
			name		VARCHAR(128),
			p_name		VARCHAR(128),
			typeid		INT,
			p_typeid	INT)
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('ndFillObjTable: failed to create temp table #n_n', 18, -1)  
		GOTO ERROUT2
	END
	INSERT	#n_n (
			ndid,
			name,
			p_name,
			typeid,
			p_typeid )
	SELECT	ndid,
			name,
			p_name,
			typeid,
			p_typeid 
	FROM	#ndNewObj_2 
	ORDER BY ndid
	SELECT	@prev_val	=	0,
			@seed		=	1
	WHILE (@seed > 0)
	BEGIN
		SELECT	TOP 1 
				@ndid		=	ndid,
				@xname		=	name,
				@p_xname	=	p_name,
				@p_xtypeid	=	p_typeid 
		FROM	#n_n 
		WHERE	ndid	>	@prev_val 
		ORDER	BY ndid
		SELECT	@seed = @@ROWCOUNT
		IF(@seed > 0)
		BEGIN
			SELECT	@prev_val	=	@ndid,
					@p_objpath	=	NULL

			SELECT	@p_objpath	=	objpath 
			FROM	#objpath 
			WHERE	ndid	=	(SELECT	MAX(ndid) 
								FROM	#n_n 
								WHERE	name	=	@p_xname 
								AND		typeid	=	@p_xtypeid		
								AND		ndid	<	@ndid)

			UPDATE	#objpath
			SET		objpath	=	@p_objpath + ':' + @xname
			WHERE	ndid	=	@ndid
			IF (@@ERROR<>0)
			BEGIN
				EXEC master..nqp_sp_error @pidx
				RAISERROR('ndFillObjTable: failed to update #objpath',18,-1)
				RETURN -1
			END
		END
	END
	DROP TABLE #n_n

	INSERT #oldobjpath (ndid) SELECT ndid FROM #ndOldObj ORDER BY ndid
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('ndFillObjTable: failed to insert #oldobjpath from #ndOldObj', 18, -1)
		GOTO ERROUT2
	END

	SET CONCAT_NULL_YIELDS_NULL OFF 

	
	CREATE TABLE #n_o (
			ndid		INT		NOT NULL PRIMARY KEY CLUSTERED,
			name		VARCHAR(128),
			p_name		VARCHAR(128),
			p_typeid	INT)
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('ndFillObjTable: failed to create temp table #n_o', 18, -1)  
		GOTO ERROUT2
	END
	
	INSERT #n_o	(
			ndid,
			name,
			p_name,
			p_typeid )
	SELECT	ndid,
			name,
			p_name,
			p_typeid 
	FROM	#ndOldObj 
	ORDER BY ndid
	SELECT	@prev_val	=	0,
			@seed		=	1
	WHILE (@seed > 0)
	BEGIN
		SELECT	TOP 1 
				@ndid		=	ndid,
				@xname		=	name,
				@p_xname	=	p_name,
				@p_xtypeid	=	p_typeid 
		FROM	#n_o 
		WHERE	ndid	>	@prev_val  
		ORDER BY ndid 
		SET @seed = @@ROWCOUNT
		IF(@seed > 0)
		BEGIN
			SELECT	@prev_val	=	@ndid,
					@p_objpath	=	NULL
			SELECT	@p_objpath	=	objpath 
			FROM	#oldobjpath 
			WHERE	ndid	=	(SELECT MAX(ndid) FROM #ndOldObj WHERE name=@p_xname AND typeid=@p_xtypeid AND ndid<@ndid)

			UPDATE	#oldobjpath
			SET		objpath	=	@p_objpath + ':' + @xname
			WHERE	ndid	=	@ndid
			IF (@@ERROR<>0)
			BEGIN
				EXEC master..nqp_sp_error @pidx
				RAISERROR('ndFillObjTable: failed to update #oldobjpath',18,-1)
				RETURN -1
			END
		END 
	END
	DROP TABLE #n_o
	
	
	
	
	IF EXISTS (SELECT TOP 1 ServerName FROM dbo.DeletedObject)
	BEGIN
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('ndFillObjTable: failed in IF EXISTS (SELECT ServerName FROM dbo.DeletedObject)',18, -1)
			GOTO ERROUT2
		END
		SELECT @name = name FROM #ndNewObj_2 WHERE ndid = 1

		DELETE	#ndNewObj_2
		FROM	(SELECT ndid
				FROM	#objpath			O,
						dbo.DeletedObject	D
				WHERE	O.objpath		=	D.FullObjPath 
				AND		D.ServerName	=	@name) AS X (ndid)
		WHERE	#ndNewObj_2.ndid	=	X.ndid
		AND		X.ndid				<>	1	
		IF (@@ERROR <> 0) 
		BEGIN
			RAISERROR('ndFillObjTable: failed to delete ndNewObj for permanently deleted objects', 18, -1)
			GOTO ERROUT2
		END

		DELETE	#objpath
		FROM	dbo.DeletedObject	D
		WHERE	D.ServerName	=	@name
		AND		D.FullObjPath	=	#objpath.objpath
		IF (@@ERROR <> 0) 
		BEGIN
			RAISERROR('ndFillObjTable: failed to delete #objpath for permanently deleted objects', 18, -1)
			GOTO ERROUT2
		END
	END
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('ndFillObjTable: failed in IF EXISTS (SELECT ServerName FROM dbo.DeletedObject)',	18, -1)
		GOTO ERROUT2
	END

	
	
	CREATE TABLE #TT(ndid INT)
	IF (@@ERROR <> 0) 
	BEGIN
		RAISERROR('ndFillObjTable: failed to create temp table #TT', 18, -1)
		GOTO ERROUT2
	END

	INSERT	#TT (ndid)
	SELECT	B.ndid
	FROM	#ndNewObj_2 A, 
			#ndOldObj	B, 
			#objpath	C, 
			#oldobjpath D
	WHERE	A.ndid		=	C.ndid 
	AND		B.ndid		=	D.ndid 
	AND		A.name		=	B.name 
	AND		A.typeid	=	B.typeid 
	AND		A.p_name	=	B.p_name 
	AND		A.p_typeid	=	B.p_typeid 
	AND		ISNULL(C.objpath,'') = ISNULL(D.objpath,'')
	IF (@@ERROR <> 0) 
	BEGIN
		RAISERROR('ndFillObjTable: failed to populate temp table #TT', 18, -1)
		GOTO ERROUT2
	END

	UPDATE	#ndOldObj
	SET		status	=	1 
	WHERE	#ndOldObj.ndid IN (SELECT ndid FROM #TT)
	IF (@@ERROR <> 0) 
	BEGIN
		RAISERROR('ndFillObjTable: failed to mark obj existence in #ndOldObj', 18, -1)
		GOTO ERROUT2
	END
	DROP TABLE #TT
	
	CREATE TABLE #TT2(
			ndid	INT , 
			objid	INT	)
	IF (@@ERROR <> 0) 
	BEGIN
		RAISERROR('ndFillObjTable: failed to create temp table #TT2', 18, -1)
		GOTO ERROUT2
	END

	INSERT #TT2 (
			ndid,
			objid	)
	SELECT	A.ndid, 
			B.objid 
	FROM	#ndNewObj_2 A, 
			#ndOldObj	B, 
			#objpath	C, 
			#oldobjpath D
	WHERE	A.ndid		=	C.ndid 
	AND		B.ndid		=	D.ndid 
	AND		A.name		=	B.name 
	AND		A.typeid	=	B.typeid 
	AND		A.p_name	=	B.p_name 
	AND		A.p_typeid	=	B.p_typeid 
	AND		ISNULL(C.objpath,'') = ISNULL(D.objpath,'')
	IF (@@ERROR <> 0) 
	BEGIN
		RAISERROR('ndFillObjTable: failed to populate temp table #TT2', 18, -1)
		GOTO ERROUT2
	END

	UPDATE	#ndNewObj_2 
	SET		objid	=	#TT2.objid 
	FROM	#TT2 
	WHERE	#ndNewObj_2.ndid	=	#TT2.ndid 
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('ndFillObjTable: failed to update table #ndNewObj_2', 18, -1)  
		GOTO ERROUT2
	END 
	
	DROP TABLE #TT2
	 
	IF (@ntdisc = 1)
	BEGIN 
		UPDATE	#ndOldObj 
		SET		status	=	1 
		WHERE	typeid		IN	(SELECT TypeID from dbo.fnListAllMachineType(0) )
		AND		p_typeid	=	1 
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('ndFillObjTable: failed to mark obj existence in #ndOldObj', 18, -1) 
			GOTO ERROUT2
		END
		
		UPDATE	#ndNewObj_2
		SET		objid	=	@machineobjid
		WHERE	typeid		IN	(SELECT TypeID from dbo.fnListAllMachineType(0) )
		AND		p_typeid	<=	1  
		IF (@@ERROR <> 0)
		BEGIN 
			RAISERROR('ndFillObjTable: failed to update table ndNewObj', 18, -1) 
			GOTO ERROUT2
		END  
	END
	ELSE 
	BEGIN 
		UPDATE	#ndOldObj 
		SET		status	=	1 
		WHERE	p_typeid	=	1 
		AND		status		=	0
		IF (@@ERROR <> 0) 
		BEGIN
			RAISERROR('ndFillObjTable: failed to mark obj existence in #ndOldObj', 18, -1) 
			GOTO ERROUT2
		END
		UPDATE	#ndNewObj_2 
		SET		objid	=	@rootobjid
		WHERE	p_typeid	IN	(SELECT TypeID from dbo.fnListAllMachineType(0) )
		AND		objid		IS	NULL
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('ndFillObjTable: failed to update table #ndNewObj_2', 18, -1)
			GOTO ERROUT2
		END
	END

	
	IF EXISTS (SELECT TOP 1 1 FROM #ndOldObj WHERE status=0)
	BEGIN
	
	 
	
		DECLARE @xobjid INT
		
		INSERT #deleteobj (
				ObjID	)
		SELECT	DISTINCT 
				O.objid 
		FROM	#ndOldObj		O,
				dbo.JobObject	T, 
				dbo.Job J WITH (index=PK_Job_1__16) 
        WHERE	O.status	=	0 
		AND		O.objid		=	T.TargetObjID
		AND		T.JobID		=	J.JobID
		AND		J.Status & 0x080000000	=	0 
		AND		T.Status & 0x08000000	=	0
	
		IF EXISTS(SELECT TOP 1 1 FROM #deleteobj)
		BEGIN	    		
			CREATE TABLE #obj_temp (ObjID INT PRIMARY KEY CLUSTERED)
			IF (@@ERROR <> 0)
			BEGIN
				RAISERROR('ndFillObjTable: failed to create temp table #obj_temp', 18, -1)  
				GOTO ERROUT2
			END

			INSERT	#obj_temp	(
					ObjID	)
			SELECT	ObjID 
			FROM	#deleteobj
			SELECT	@prev_val	=	0,
					@seed		=	1
			WHILE(@seed > 0)
			BEGIN
				SELECT	TOP 1 
						@xobjid	= ObjID 
				FROM	#obj_temp 
				WHERE	ObjID	<	@prev_val 
				ORDER BY ObjID DESC
				SELECT	@seed	=	@@ROWCOUNT
				IF (@seed > 0)
				BEGIN
            		SELECT	@prev_val	=	@xobjid
        			IF EXISTS(SELECT ObjID FROM dbo.Object WHERE ObjID = @xobjid AND Status & 0x08000000 = 0)
        			BEGIN
        				EXEC @rc = dbo.DeleteObject @xobjid, 0 , 1 , @msremain output, @mslist output
						IF (@rc <> 0)
						BEGIN
							RAISERROR('ndFillObjTable: failed to delete objid %d',18,-1,@xobjid)
							GOTO ERROUT2
						END
					END
				END
			END 
			DROP TABLE #obj_temp
		END
		 
		
		UPDATE	dbo.ViewHierarchy
		SET		dbo.ViewHierarchy.Status			=	dbo.ViewHierarchy.Status | 0x08000000,
				dbo.ViewHierarchy.ModificationTime	=	@mt
		FROM	#ndOldObj S  
		WHERE	dbo.ViewHierarchy.ObjID		=	S.objid 
		AND		S.status					=	0
	    AND		dbo.ViewHierarchy.Status & 0x08000000 = 0
		IF (@@ERROR <> 0) 
		BEGIN
			RAISERROR('ndFillObjTable: failed to remove objects from ViewHierarchy',18,-1)
			GOTO ERROUT2
		END
		
		UPDATE	dbo.Object 
		SET		dbo.Object.Status	=	dbo.Object.Status | 0x08000000,  	
				JobCount			=	0,
				C1EventCount		=	0,
				C2EventCount		=	0,
				C3EventCount		=	0,
				C4EventCount		=	0,			
				QDW_Flag			=	 NULL  
		FROM	dbo.#ndOldObj S
		WHERE	dbo.Object.ObjID	=	S.objid 
		AND		S.status			=	0 
		AND		dbo.Object.Status & 0x08000000 = 0
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('ndFillObjTable: failed to remove objects from Object',18,-1)
			GOTO ERROUT2
		END
	END

ADJOBJ:
	
	
	IF EXISTS (SELECT TOP 1 1 FROM #ndNewObj_2 WHERE name = 'File System')
	BEGIN
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('ndFillObjTable: failed in IF EXISTS (SELECT * FROM #ndNewObj_2 WHERE name = ''File System''))',18, -1)
			GOTO ERROUT2
		END
		
		UPDATE	dbo.Object
		SET		DiscoveryTime	=	disctime,
				String1			=	str1,
				String2			=	str2,
				String3			=	str3,
				String4			=	str4,
				String5			=	str5,
				String6			=	str6,
				String7			=	str7,
				String8			=	str8, 
				QDW_Flag		=	NULL, 
				dbo.Object.Name =	CASE N.name WHEN 'File System' THEN 'File System' ELSE dbo.Object.Name END
		FROM	#ndNewObj_2 N
		WHERE	dbo.Object.ObjID	=	N.objid 
		AND		N.objid				IS NOT NULL
	END
	ELSE
	BEGIN
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('ndFillObjTable: failed in IF EXISTS (SELECT * FROM #ndNewObj_2 WHERE name = ''File System''))',18, -1)
			GOTO ERROUT2
		END
		UPDATE	dbo.Object
		SET		DiscoveryTime	=	disctime,
				String1			=	str1,
				String2			=	str2,
				String3			=	str3,
				String4			=	str4,
				String5			=	str5,
				String6			=	str6,
				String7			=	str7,
				String8			=	str8, 
				QDW_Flag		=	NULL 
		FROM	#ndNewObj_2 N
		WHERE	dbo.Object.ObjID	=	N.objid 
		AND		N.objid				IS NOT NULL
	END
	IF (@@ERROR <> 0)
	BEGIN 
		RAISERROR('ndFillObjTable: failed to update table Object', 18, -1)
		GOTO ERROUT2
	END

	
	IF (@ntdisc=1) AND (NOT EXISTS (SELECT TOP 1 1 FROM dbo.ViewHierarchy WHERE ViewID=@viewid AND ObjID=@machineobjid AND Status & 0x08000000 <> 0x08000000))
	BEGIN
	
		SELECT	@iconid	=	iconid 
		FROM	#ndNewObj_2 
		WHERE	objid		=	@machineobjid 
		AND		typeid IN (SELECT TypeID from dbo.fnListAllMachineType(0) )
		AND		p_typeid	=	1 
		AND		iconid		IS NOT NULL
  

		EXEC @rc = dbo.CreateViewHierarchy @viewid,@machineobjid,@viewroot,@iconid
		IF (@rc <> 0)
		BEGIN
			RAISERROR('ndFillObjTable: failed to insert view %s INTo ViewHierarchy', 18, -1, @viewname)
			GOTO ERROUT2
		END
	END 

	
	CREATE TABLE #n_p (
		ndid INT	NOT NULL, 
		name		VARCHAR(128), 
		typeid		INT, 
		p_name		VARCHAR(128), 
		p_typeid	INT, 
		disctime	INT,
		str1		VARCHAR(128), 
		str2		VARCHAR(128),
		str3		VARCHAR(128), 
		str4		VARCHAR(128),
		str5		VARCHAR(128), 
		str6		VARCHAR(128),
		str7		VARCHAR(128), 
		str8		VARCHAR(128),
		iconid		INT NULL,
		platform	INT NOT NULL,
		level_no	INT NULL	)

	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('ndFillObjTable: failed to create temp table #n_p', 18, -1)  
		GOTO ERROUT2
	END

	SELECT	@prev_val	= 0,
			@seed		= 1
	DECLARE @platform 	INT,
			@level_no	INT
	
	INSERT	#n_p (
			ndid, name, typeid,	p_name, p_typeid, disctime,	
			str1, str2,	str3, str4,	str5, str6, str7, str8,
			iconid,platform,level_no	)
	SELECT	ndid, name, typeid, p_name, p_typeid, disctime,
			str1, str2, str3, str4, str5, str6, str7, str8,
			iconid, platform, level_no 
	FROM	#ndNewObj_2 
	WHERE	objid IS NULL 
	ORDER BY ndid 

	WHILE(@seed > 0)
	BEGIN
		SELECT	TOP 1 
				@ndid		=	ndid,
				@name		=	name,
				@typeid		=	typeid,
				@p_name		=	p_name,
				@p_typeid	=	p_typeid,
				@disctime	=	disctime,
				@str1		=	str1,
				@str2		=	str2,
				@str3		=	str3,
				@str4		=	str4,
				@str5		=	str5,
				@str6		=	str6,
				@str7		=	str7,
				@str8		=	str8,
				@iconid		=	iconid,
				@platform	=	platform,
				@level_no	=	level_no 
		FROM	#n_p 
		WHERE	ndid	>	@prev_val 
		ORDER BY ndid
		
		SELECT	@seed = @@ROWCOUNT
		IF(@seed > 0)
		BEGIN
			SELECT @prev_val = @ndid
			
			IF @p_typeid IN (SELECT TypeID from dbo.fnListAllMachineType(0) )
				SELECT @parentobjid = @machineobjid
			ELSE
				
				SELECT	@parentobjid	=	objid 
				FROM	#ndNewObj_2 
				WHERE	ndid	=	CASE WHEN @level_no = -1 THEN 
										(SELECT MAX(ndid) 
										FROM	#ndNewObj_2 
										WHERE	name	=	@p_name 
										AND		typeid	=	@p_typeid 
										
										AND		ndid	<	@ndid)
									ELSE
										(SELECT MAX(ndid) 
										FROM	#ndNewObj_2 
										WHERE	name	=	@p_name 
										AND		typeid	=	@p_typeid 
										AND 	level_no=	@level_no-1
										AND		ndid	<	@ndid)
									END
			IF (@@ROWCOUNT<>1 OR @parentobjid IS NULL)
			BEGIN 
				RAISERROR('ndFillObjTable: invalid parent object name %s, typeid %d for object name %s, typeid %d',18,-1,@p_name,@p_typeid,@name,@typeid)
				GOTO ERROUT2
			END

			EXEC @rc = dbo.CreateObject @objid OUTPUT, @name, @typeid, @disctime, 0, @platform, 0, @machineobjid, 
							@str1, @str2, @str3, @str4, @str5, @str6, @str7, @str8, @p_name, @p_typeid, @rootsrvobjid
			IF (@rc <> 0)
			BEGIN
				RAISERROR('ndFillObjTable: CreateObject failed', 18, -1)
				GOTO ERROUT2
			END 
			IF ((@p_typeid IN (SELECT TypeID from dbo.fnListAllMachineType(0) )) AND @ntdisc = 0)  
				EXEC @rc = dbo.CreateViewHierarchy @viewid, @objid, @viewroot, @iconid
			ELSE
				EXEC @rc = dbo.CreateViewHierarchy @viewid, @objid, @parentobjid, @iconid

			IF (@rc <> 0)
			BEGIN
				RAISERROR('ndFillObjTable: failed to insert view %s INTo ViewHierarchy', 18, -1, @viewname)
				GOTO ERROUT2
			END

			IF (@viewid <> 0)
			BEGIN 
				EXEC @rc = dbo.CreateViewHierarchy 0,@objid,@parentobjid,@iconid
				IF (@rc <> 0)
				BEGIN
					RAISERROR('ndFillObjTable: failed to insert master view INTo ViewHierarchy', 18, -1)
					GOTO ERROUT2
				END
			END 

			UPDATE	#ndNewObj_2 
			SET		objid	=	@objid 
			WHERE	ndid	=	@ndid
			IF (@@ERROR<>0)
			BEGIN
				RAISERROR('ndFillObjTable: failed to set #ndNewObj_2.objid to %d',18,-1,@objid)
				GOTO ERROUT2
			END
		END
	END
	
	DROP TABLE #n_p
	
	IF(@platform IS NULL)
		SELECT @platform = platform FROM #ndNewObj_2 WHERE objid = @machineobjid
	DECLARE @p INT
	SELECT	@p	=	Platform 
	FROM	dbo.Object WITH	(NOLOCK) 
	WHERE	ObjID	=	@machineobjid
	IF (@platform IS NOT NULL AND @p = 0 AND @platform <> 0)
	BEGIN
		
		UPDATE	dbo.Object 
		SET		Platform	=	@platform 
		WHERE	ObjID		=	@machineobjid
		IF	(@@ERROR<>0)
		BEGIN
			RAISERROR('ndFillObjTable: failed to update platform info in object for object id %d',18,-1,@machineobjid)
			GOTO ERROUT2
		END
	END

	
	
	IF (@ntdisc=0)
	BEGIN
		SELECT	@rootsrvobjid	=	MIN(objid) 
		FROM	#ndNewObj_2

		EXEC master..nq_time @mt output

		UPDATE	dbo.Object
		SET		RootSrvObjID		=	@rootsrvobjid, 
				ModificationTime	=	@mt
		FROM	#ndNewObj_2
		WHERE	dbo.Object.ObjID	=	#ndNewObj_2.objid
		IF (@@ERROR<>0)
		BEGIN
			EXEC master..nqp_sp_error @pidx
			RAISERROR('ndFillObjTable: failed to set Object.RootSrvObjID',18,-1)
			RETURN -1
		END
	END

	

	TRUNCATE TABLE #objpath
	INSERT	#objpath (ndid) 
	SELECT	ndid 
	FROM	#ndNewObj_2 
	ORDER BY ndid

	SET CONCAT_NULL_YIELDS_NULL OFF 

	CREATE TABLE #n_n2 (
			ndid		INT NOT NULL PRIMARY KEY CLUSTERED, 
			name		VARCHAR(128),
			p_name		VARCHAR(128), 
			p_typeid	INT	)
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('ndFillObjTable: failed to create temp table #n_n2', 18, -1)  
		GOTO ERROUT2
	END
	
	INSERT	#n_n2 (
			ndid,
			name,
			p_name,
			p_typeid	)
	SELECT	ndid,
			name,
			p_name,
			p_typeid 
	FROM	#ndNewObj_2 
	ORDER BY ndid
	SELECT	@prev_val	=	0,
			@seed		=	1
	WHILE(@seed > 0)
	BEGIN
		SELECT	TOP 1	
				@ndid	=	ndid,
				@xname	=	name,
				@p_xname	=	p_name,
				@p_xtypeid	=	p_typeid 
		FROM	#n_n2 
		WHERE	ndid	>	@prev_val 
		ORDER BY ndid
		SELECT	@seed = @@ROWCOUNT
		IF(@seed > 0)
		BEGIN
			SELECT	@prev_val	=	@ndid,
					@p_objpath	=	NULL
			SELECT	@p_objpath	=	objpath 
			FROM	#objpath 
			WHERE	ndid	=	(SELECT	MAX(ndid) 
								FROM	#ndNewObj_2 
								WHERE	name	=	@p_xname 
								AND		typeid	=	@p_xtypeid 
								AND		ndid	<	@ndid)
			
			UPDATE	#objpath
			SET		objpath	=	@p_objpath + ':' + @xname
			WHERE	ndid	=	@ndid
			IF (@@ERROR<>0)
			BEGIN
				EXEC master..nqp_sp_error @pidx
				RAISERROR('ndFillObjTable: failed to update #objpath',18,-1)
				RETURN -1
			END
		END
	END

	DROP TABLE #n_n2

	
	DELETE	dbo.ObjectProp 
	WHERE	MachineObjID	=	@machineobjid 
	AND		ObjID IN (SELECT objid FROM #ndNewObj_2) 
	AND		Name LIKE 'FullObjPath%'
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('ndFillObjTable: failed to delete ObjectProp',18,-1)
		GOTO ERROUT2
	END

	
	INSERT	dbo.ObjectProp (	
			ObjID,	
			Name, 
			Format, 
			ValueStr, 
			Status, 
			MachineObjID) 
	SELECT	DISTINCT 
			A.objid, 
			'FullObjPath', 
			'String', 
			B.objpath, 
			1, 
			@machineobjid 
	FROM	#ndNewObj_2		A, 
			#objpath		B 
	WHERE	A.objid	IS NOT NULL 
	AND		A.ndid	=	B.ndid
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('ndFillObjTable: failed to insert ObjectProp FullObjPath',18,-1)
		GOTO ERROUT2
	END

	
	TRUNCATE TABLE dbo.ndNewObj
	DELETE	#ndOldObj
	IF EXISTS (SELECT TOP 1 1 FROM dbo.Version WITH (index=PK_Version_1__17) WHERE MachineName=@machinename AND Component=@viewname)
	BEGIN
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('ndFillObjTable: failed in IF EXISTS (SELECT TOP 1 1 FROM dbo.Version (index=PK_Version_1__17) WHERE MachineName=...',18, -1)
			GOTO ERROUT2
		END
		UPDATE dbo.Version SET Version=@version WHERE MachineName=@machinename AND Component=@viewname
	END
	ELSE
	BEGIN
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('ndFillObjTable: failed in IF EXISTS (SELECT TOP 1 1 FROM dbo.Version (index=PK_Version_1__17) WHERE MachineName=...',18, -1)
			GOTO ERROUT2
		END
		INSERT dbo.Version (MachineName, Component, Version) VALUES (@machinename, @viewname, @version)
	END
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('ndFillObjTable: failed to update/insert Version',18,-1)
		GOTO ERROUT2
	END
	
	
	IF (@resetdisc = 1)
	BEGIN
		
		UPDATE dbo.Object SET Status = (Status|0x20000004) WHERE ObjID=@machineobjid 
		IF (@@ERROR<>0)
		BEGIN
			RAISERROR('ndFillObjTable: failed to update Object.Status of machine objid %d',18,-1,@machineobjid)
			GOTO ERROUT2
		END
	END
	ELSE
	BEGIN
		UPDATE dbo.Object SET Status = (Status|0x4) WHERE ObjID=@machineobjid 
		IF (@@ERROR<>0)
		BEGIN
			RAISERROR('ndFillObjTable: failed to update Object.Status of machine objid %d',18,-1,@machineobjid)
			GOTO ERROUT2
		END
	END

	UPDATE	dbo.ViewHierarchy
	SET		ModificationTime	=	@mt
	WHERE	ObjID IN (SELECT SrvObjID FROM dbo.ViewServerObject WHERE MachObjID = @machineobjid)
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('ndFillObjTable: failed to update the VH ModificationTime %d',18,-1,@machineobjid)
		GOTO ERROUT2
	END

	UPDATE	dbo.ViewServerObject
	SET		ModificationTime	=	@mt
	WHERE	MachObjID			=	@machineobjid
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('ndFillObjTable: failed to update the VH ModificationTime %d',18,-1,@machineobjid)
		GOTO ERROUT2
	END

	EXEC master..nqp_sp_done @pidx, @stime
	RETURN 0

ERROUT2:
	DELETE #ndOldObj 
ERROUT1: 
	TRUNCATE TABLE dbo.ndNewObj 
	EXEC master..nqp_sp_error @pidx
	RETURN -1
END


GO


