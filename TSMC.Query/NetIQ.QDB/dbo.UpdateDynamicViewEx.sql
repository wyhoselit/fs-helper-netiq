IF OBJECT_ID ( 'dbo.UpdateDynamicViewEx', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateDynamicViewEx]
GO


CREATE PROCEDURE [dbo].[UpdateDynamicViewEx]	
@viewid int = NULL,		
	@rootsrvobjid int = NULL	
WITH ENCRYPTION
AS



DECLARE @viewroot int, @nquery nvarchar(3800), @nquery2 nvarchar(3800),
		@rc int, @rootmachineobjid int, @iter int,
		@srvname varchar(128),@fromparentgrpid int,@grpobjid int,
		@mt int
DECLARE @myerror	int
DECLARE @myrowcount	int
DECLARE @sql_application	varchar(512)
DECLARE @sql_machine		varchar(512)
DECLARE @view_type		varchar(40)
DECLARE @nq_debug	int
DECLARE @stime 		int, 	@pidx int
DECLARE @Count int, @loopCount int, @dummy int

EXEC master..nqp_sp_try 'UpdateDynamicViewEx', @pidx output, @stime output

EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	IF (@nq_debug=1)
		RAISERROR('failed dbo.GetGlobalPref 9999; @rc %d.', 10, -1, @rc)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

SET NOCOUNT ON




IF NOT EXISTS (SELECT ViewID FROM dbo.Query WITH (NOLOCK))
BEGIN
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
END

CREATE TABLE #dv_udv (id int IDENTITY (1,1), viewid int, viewroot int, view_type varchar(40))
IF (@@ERROR<>0)
BEGIN
	RAISERROR('UpdateDynamicViewEx: failed to create table #dv_udv, viewid %d, rootsrvobjid %d',
		10,-1,@viewid,@rootsrvobjid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END


IF (@viewid IS NULL)
BEGIN
	INSERT #dv_udv (viewid, viewroot, view_type)
	SELECT DISTINCT V.ViewID, V.RootObjID, V.ViewType
		FROM dbo.Query Q WITH(NOLOCK),dbo.Views V WITH(NOLOCK)
		WHERE Q.ViewID=V.ViewID
		AND Q.ParentGrpObjID=0
		AND Q.GrpObjID=0
END
ELSE
BEGIN
	IF NOT EXISTS (SELECT ViewID FROM dbo.Query WITH (NOLOCK) WHERE ViewID=@viewid)
	BEGIN
		RAISERROR('UpdateDynamicViewEx: invalid dynamic viewid %d',10,-1,@viewid)
		exec master..nqp_sp_error @pidx
		RETURN -1
	END

	INSERT #dv_udv (viewid, viewroot, view_type)
		SELECT @viewid, v.RootObjID, v.ViewType
		FROM dbo.Views v WITH (NOLOCK)
		WHERE v.ViewID=@viewid
END





CREATE TABLE #r (rootsrvobjid int not null, rootmachineobjid int not null)
IF (@@ERROR<>0)
BEGIN
	RAISERROR('UpdateDynamicViewEx: failed to create table #r, viewid %d, rootsrvobjid %d',
		10,-1,@viewid,@rootsrvobjid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

IF (@rootsrvobjid IS NULL)
BEGIN

	INSERT #r (rootsrvobjid,rootmachineobjid)
		SELECT MachObjID, SrvObjID FROM dbo.ViewServerObject v WITH (NOLOCK)
			WHERE v.ViewID=0
			AND v.MachObjID IS NOT NULL
			AND v.Status&0x08000000=0
			ORDER BY MachObjID, SrvObjID

END
ELSE
BEGIN
	SELECT @rootmachineobjid = MachObjID
		FROM dbo.ViewServerObject WITH (NOLOCK)
		WHERE ViewID=0
		AND SrvObjID=@rootsrvobjid
		AND MachObjID IS NOT NULL

		AND Status&0x08000000=0
	
	SELECT @myerror=@@ERROR, @myrowcount = @@ROWCOUNT
	IF (@myerror <> 0 OR @myrowcount > 1)
	BEGIN
		RAISERROR('UpdateDynamicViewEx: SELECT @rootmachineobjid error rootsrvobjid %d, viewid %d, @myerror=%d, @myrowcount=%d',
			10,-1,@rootsrvobjid,@viewid, @myerror, @myrowcount)
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
	IF (@myrowcount = 0) 
	BEGIN
		RAISERROR('UpdateDynamicViewEx: the server may have been deleted rootsrvobjid %d, viewid %d',
			10,-1,@rootsrvobjid,@viewid)
		exec master..nqp_sp_done @pidx, @stime
		RETURN 0
	END

	INSERT #r (rootsrvobjid, rootmachineobjid) 
	 SELECT DISTINCT SrvObjID, MachObjID
	  FROM dbo.ViewServerObject WITH (NOLOCK)
	   WHERE ViewID = 0
	   AND MachObjID = @rootmachineobjid

	   AND Status&0x08000000=0
	    ORDER BY MachObjID, SrvObjID
END




CREATE TABLE #o1_udv (machobjid int NOT NULL, srvobjid int NOT NULL)
IF (@@ERROR<>0)
BEGIN
	RAISERROR('UpdateDynamicViewEx: failed to create #o1_udv, viewid %d, rootsrvobjid %d',
		10,-1, @viewid, @rootsrvobjid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END
	
CREATE TABLE #o2_udv (machobjid int NOT NULL, srvobjid int NOT NULL)
IF (@@ERROR<>0)
BEGIN
	RAISERROR('UpdateDynamicViewEx: failed to create #o2_udv, viewid %d, rootsrvobjid %d',
		10,-1, @viewid, @rootsrvobjid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END


CREATE TABLE #n_udv (machobjid int NOT NULL, srvobjid int NOT NULL)
IF (@@ERROR<>0)
BEGIN
	RAISERROR('UpdateDynamicViewEx: failed to create #n_udv, viewid %d, rootsrvobjid %d',
		10,-1,@viewid,@rootsrvobjid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END


CREATE TABLE #srv_udv (machobjid int NOT NULL, srvobjid int NOT NULL, srvname VARCHAR(128) NULL)
IF (@@ERROR<>0)
BEGIN
	RAISERROR('UpdateDynamicViewEx: failed to create #srv_udv, viewid %d, rootsrvobjid %d',
		10,-1,@viewid,@rootsrvobjid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

CREATE TABLE #insertedsrv_udv (viewid int not null, srvobjid int not null)
IF (@@ERROR<>0)
BEGIN
	RAISERROR('UpdateDynamicViewEx: failed to create #insertedsrv_udv, viewid %d, rootsrvobjid %d',
		10,-1,@viewid,@rootsrvobjid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END
CREATE TABLE #loop_sql 	(RId int IDENTITY (1,1) not null, rSQL nvarchar(3800))
CREATE TABLE #srv_udv_copy (RId int Identity (1,1) not null, machobjid int NOT NULL, srvobjid int NOT NULL, srvname VARCHAR(128) NULL)
CREATE TABLE #rSQLGrp (RId INT IDENTITY (1,1), gSQL NVARCHAR(3800), GrpObjID int)






SELECT @Count = COUNT(id), @loopCount = 1 FROM #dv_udv
WHILE(@Count > 0)
BEGIN
	SELECT	@viewid = viewid, @viewroot = viewroot, @view_type = view_type 
	FROM	#dv_udv 
	WHERE	id = @loopCount
	
	IF (@viewid IS NOT NULL) 
	BEGIN
		TRUNCATE TABLE #insertedsrv_udv

		
		BEGIN TRANSACTION UpdateDynamicViewExLoop
		
		
		WHILE(EXISTS(SELECT * FROM dbo.ndNewObj WITH (NOLOCK)))
		BEGIN
		WAITFOR DELAY '00:00:05'
		END
		SELECT @dummy = 1 FROM dbo.ndNewObj WITH (TABLOCKX)
		IF(@@ERROR <> 0)
		BEGIN
		RAISERROR('UpdateDynamicViewEx: Discovery running ... aborting',18,-1)
		ROLLBACK TRANSACTION UpdateDynamicViewExLoop
		GOTO EndLoop1
		END

		EXEC master..nq_time @mt output

		
		UPDATE	vs
		SET		vs.Status           = vs.Status | 0x08000000,
				vs.ModificationTime = @mt
		FROM	dbo.ViewServerObject vs, #r
		WHERE	vs.ViewID=@viewid
		AND		vs.SrvObjID = #r.rootsrvobjid
		AND		vs.Status&0x08000000 = 0
		IF (@@ERROR<>0)
		BEGIN
			ROLLBACK TRANSACTION UpdateDynamicViewExLoop
			RAISERROR('UpdateDynamicViewEx: failed to mark-delete ViewServerObject, viewid %d',10,-1,@viewid)
			GOTO EndLoop
		END

		
		UPDATE	A
		SET		Status           = A.Status | 0x08000000,
				ModificationTime = @mt
		FROM dbo.ViewHierarchy A, dbo.Object B WITH (NOLOCK), #r
		WHERE A.ViewID = @viewid
		AND A.Status&0x08000000 = 0
		AND A.ObjID = B.ObjID
		AND B.TypeID > 1
		AND B.Status&0x08000000 = 0
		
		AND B.RootSrvObjID = #r.rootsrvobjid	
						
		IF (@@ERROR<>0)
		BEGIN
			ROLLBACK TRANSACTION UpdateDynamicViewExLoop
			RAISERROR('UpdateDynamicViewEx: failed to mark-delete ViewHierarchy, viewid %d',10,-1,@viewid)
			GOTO EndLoop
		END

		
		SELECT @iter = 0

		
		DECLARE @startChk int, @nRowId int
		SELECT @startChk = 1

		TRUNCATE TABLE #loop_sql		
		INSERT 	#loop_sql (rSQL) 
		SELECT 	SQL
		FROM 	dbo.Rules r, dbo.Query q
		WHERE 	q.ViewID=@viewid
		AND   	q.RuleID = r.RuleID
		AND   	ParentGrpObjID=0  
		AND   	GrpObjID=0	

		SELECT @startChk = COUNT(RId), @nRowId = 1 FROM #loop_sql
		WHILE (@startChk > 0)
		BEGIN
			SELECT @nquery = rSQL FROM #loop_sql WHERE RId = @nRowId
			
			TRUNCATE TABLE #o1_udv
			
			
			EXEC @rc = sp_executesql @nquery, N'@rootmachineobjid int',  @rootmachineobjid=@rootmachineobjid
			
			IF (@rc <> 0 OR @@ERROR<>0 OR @rc IS NULL)
			BEGIN
				RAISERROR('UpdateDynamicViewEx: failed to execute query %s, viewid %d, rootsrvobjid %d',
					10,-1,@nquery, @viewid, @rootsrvobjid)
				ROLLBACK TRANSACTION UpdateDynamicViewExLoop
				GOTO EndLoop1
			END
		
			
			IF (@iter = 0)
			BEGIN
				
				INSERT #n_udv (machobjid, srvobjid) SELECT DISTINCT machobjid, srvobjid FROM #o1_udv
			END
			ELSE
			BEGIN
				DELETE #n_udv  
				FROM #n_udv LEFT JOIN #o1_udv
					ON  #n_udv.machobjid = #o1_udv.machobjid
					AND #n_udv.srvobjid  = #o1_udv.srvobjid
				where #o1_udv.machobjid IS NULL
			END

			EndLoop1:
			SELECT @iter = @iter + 1
			SELECT @nRowId = @nRowId + 1, @startChk = @startChk - 1
		END

		
		IF UPPER(@view_type) = 'COMPUTER'
		BEGIN
			TRUNCATE TABLE #o2_udv 
			TRUNCATE TABLE #srv_udv
			INSERT #o2_udv (machobjid, srvobjid)
				SELECT #n_udv.machobjid, #n_udv.machobjid
				FROM #n_udv
			INSERT #o2_udv (machobjid, srvobjid)
				SELECT  machobjid, srvobjid
				FROM #n_udv
			INSERT #srv_udv (machobjid, srvobjid)
				SELECT DISTINCT  o.machobjid, o.srvobjid
				FROM #o2_udv o, #r
				WHERE o.srvobjid = #r.rootsrvobjid
		END
		ELSE 
		BEGIN
			TRUNCATE TABLE #srv_udv

			INSERT #srv_udv (machobjid, srvobjid)
			SELECT DISTINCT #n_udv.machobjid, #n_udv.srvobjid
			FROM  #n_udv, #r, dbo.ViewServerObject vs WITH (NOLOCK), dbo.Views v WITH (NOLOCK)
			WHERE #n_udv.srvobjid = vs.SrvObjID
			AND #n_udv.srvobjid = #r.rootsrvobjid
			AND v.Name = @view_type
			AND v.ViewID = vs.ViewID
			AND vs.Status&0x08000000 =0 
		END

		
		UPDATE	s 
		SET		s.srvname=o.Name 
		FROM	#srv_udv s, dbo.Object o WITH (NOLOCK)
		WHERE	s.srvobjid=o.ObjID
		AND		o.Status&0x08000000=0

		IF EXISTS (SELECT srvobjid FROM #srv_udv WHERE srvname IS NULL)
		BEGIN
			ROLLBACK TRANSACTION UpdateDynamicViewExLoop
			RAISERROR('UpdateDynamicViewEx: failed to get #r.srvname, viewid %d, rootsrvobjid %d',
				10,-1,@viewid,@rootsrvobjid)
			GOTO EndLoop
		END

		
		
		
		
		
	
		TRUNCATE TABLE #srv_udv_copy
		INSERT INTO 	#srv_udv_copy (srvobjid,machobjid,srvname) 
		SELECT 	srvobjid,machobjid,srvname 
		FROM 	#srv_udv order by machobjid, srvobjid

		SELECT @startChk = COUNT(RId), @nRowId = 1 FROM #srv_udv_copy
		WHILE (@startChk > 0)
		BEGIN
			SELECT 	@rootsrvobjid=srvobjid,
					@rootmachineobjid=machobjid,
					@srvname=srvname 
			FROM 	#srv_udv_copy 
			WHERE	RId = @nRowId

			
			TRUNCATE TABLE #n_udv
			
			
			IF (@nq_debug = 1)
			BEGIN
				IF EXISTS (	SELECT viewid
							FROM #insertedsrv_udv
							WHERE viewid=@viewid
							AND srvobjid=@rootsrvobjid )
				BEGIN
					ROLLBACK TRANSACTION UpdateDynamicViewExLoop
					RAISERROR('UpdateDynamicViewEx: ASSERTION: #insertedsrv_udv.srvname contains already viewid %d, rootsrvobjid %d', 10,-1,@viewid,@rootsrvobjid)
					exec master..nqp_sp_error @pidx
					RETURN -1
				END
			END
	
			
			
			
			IF (@nq_debug = 1)
			BEGIN
				IF EXISTS (SELECT 1
					FROM dbo.ViewHierarchy WITH(NOLOCK)
					WHERE ViewID = @viewid
					AND ObjID = @rootsrvobjid
					AND Status&0x08000000 = 0)
				BEGIN
					ROLLBACK TRANSACTION UpdateDynamicViewExLoop
					RAISERROR('UpdateDynamicViewEx: ASSERTION: #insertedsrv_udv.srvname contains already viewid %d, rootsrvobjid %d', 10,-1,@viewid,@rootsrvobjid)
					exec master..nqp_sp_error @pidx
					RETURN -1
				END
			END
		
	
			EXEC @rc = dbo.UpdateDVAddSrvObjToView @viewid,@viewroot,@rootmachineobjid,@rootsrvobjid 
			IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
			BEGIN
				ROLLBACK TRANSACTION UpdateDynamicViewExLoop
				RAISERROR('UpdateDynamicViewEx: AddSrvObjToView failed to copy server %s under root of viewid %d',10,-1,@srvname,@viewid)
				GOTO EndLoop
			END
	
			
			INSERT #insertedsrv_udv (viewid, srvobjid) VALUES (@viewid, @rootsrvobjid)

			SELECT @nRowId = @nRowId + 1, @startChk = @startChk - 1
		END

		

		
		
		EXEC master..nq_time @mt output
		UPDATE	h
		SET		h.ParentObjID = m.SrvObjID,
				ModificationTime = @mt
		FROM	dbo.ViewHierarchy h, #srv_udv, dbo.ViewServerObject m
		WHERE	ObjID = #srv_udv.srvobjid
		AND		#srv_udv.srvobjid != #srv_udv.machobjid
		AND		#srv_udv.machobjid = m.SrvObjID
		AND		m.SrvObjID = m.MachObjID
		AND		h.ViewID = @viewid
		AND		m.ViewID               = @viewid
		AND		h.Status&0x08000000=0
		AND		m.Status&0x08000000=0
		SELECT @myerror=@@ERROR, @myrowcount = @@ROWCOUNT
		IF (@myerror<>0)
		BEGIN
			ROLLBACK TRANSACTION UpdateDynamicViewExLoop
			RAISERROR('UpdateDynamicViewEx: failed to move application server under machine server, group %d in view %d',10,-1,@grpobjid)
			GOTO EndLoop
		END
		IF (@myrowcount <> 0 AND @nq_debug = 1) 
		BEGIN
			
			
			
			
			

			IF EXISTS (	SELECT	1
						FROM	#n_udv n, dbo.ViewHierarchy h WITH (NOLOCK), dbo.ViewServerObject m WITH (NOLOCK)
						where	n.srvobjid != n.machobjid 
						and		n.machobjid = m.SrvObjID
						and		m.SrvObjID = m.MachObjID
						and		h.ObjID = n.srvobjid
						and		h.ParentObjID != m.MachObjID
						and		h.ViewID = @viewid
						and		m.ViewID = @viewid
						and		h.Status & 0x08000000 = 0
						and		m.Status & 0x08000000 = 0)
			BEGIN

				ROLLBACK TRANSACTION UpdateDynamicViewExLoop
				RAISERROR('UpdateDynamicViewEx: assertion: failed to move application server under machine server, group %d in view %d',10,-1,@grpobjid)
				exec master..nqp_sp_error @pidx
				RETURN -1
			END
		END


		
		
		

		
		
		TRUNCATE TABLE #rSQLGrp

		INSERT #rSQLGrp (gSQL, GrpObjID) 
		SELECT 	SQL,GrpObjID
		FROM  dbo.Rules r, dbo.Query q
		WHERE ViewID=@viewid
		AND   q.RuleID = r.RuleID
		AND   GrpObjID<>0
		AND   ParentGrpObjID<>0
		ORDER BY PrecedenceID DESC

		SELECT @nRowId = 1, @startChk = COUNT(RId) FROM #rSQLGrp
		WHILE (@startChk > 0)
		BEGIN
			SELECT 	@nquery = gSQL, 
					@grpobjid = GrpObjID
			FROM	#rSQLGrp
			WHERE	RId = @nRowId

			
			TRUNCATE TABLE #o1_udv
			TRUNCATE TABLE #n_udv
			
			EXEC @rc = sp_executesql @nquery, N'@rootmachineobjid int',  @rootmachineobjid=@rootmachineobjid
	
			
			IF (@rc <> 0 OR @@ERROR<>0 OR @rc IS NULL)
			BEGIN
				ROLLBACK TRANSACTION UpdateDynamicViewExLoop
				RAISERROR('UpdateDynamicViewEx: failed to execute query %s, viewid %d, grpobjid %d',
					10,-1,@nquery, @viewid, @grpobjid)
				GOTO EndLoop
			END
	
			INSERT	#n_udv (machobjid, srvobjid)
			SELECT DISTINCT o.machobjid, o.srvobjid
			FROM	#o1_udv o, #insertedsrv_udv i
			WHERE	o.srvobjid = i.srvobjid
	
			IF EXISTS (SELECT machobjid FROM #n_udv)
			BEGIN
			
				
				
				DELETE #n_udv
				FROM dbo.ViewServerObject s
				WHERE #n_udv.machobjid = s.SrvObjID
				AND #n_udv.machobjid != #n_udv.srvobjid
				AND s.ViewID = @viewid
				AND s.Status & 0x08000000 = 0
				select @myerror=@@ERROR, @myrowcount = @@ROWCOUNT
				IF (@myerror<>0)
				BEGIN
					
					ROLLBACK TRANSACTION UpdateDynamicViewExLoop
					RAISERROR('UpdateDynamicViewEx: failed to delete servers whose machine server is in the d-view %d already',10,-1,@viewid)
					GOTO EndLoop
				END
				IF (@myrowcount <> 0 AND @nq_debug = 1) 
				BEGIN
					
					
					select	'after deleting application servers under machine servers'
					select	n.*
					from	#n_udv n, dbo.ViewHierarchy h, dbo.ViewServerObject m
					where n.srvobjid != n.machobjid 
					and   n.machobjid = m.SrvObjID
					and   m.SrvObjID = m.MachObjID
					and   m.ViewID = @viewid
					and   m.Status & 0x08000000 = 0
					if EXISTS (select n.*
								from #n_udv n, dbo.ViewHierarchy h, dbo.ViewServerObject m
								where n.srvobjid != n.machobjid 
								and   n.machobjid = m.SrvObjID
								and   m.SrvObjID  = m.MachObjID
								and   m.ViewID = @viewid
								and   m.Status & 0x08000000 = 0)
					BEGIN
						
						ROLLBACK TRANSACTION UpdateDynamicViewExLoop
						RAISERROR('UpdateDynamicViewEx: assertion: failed to move application server under machine server, group %d in view %d',10,-1,@grpobjid,@viewid)
						exec master..nqp_sp_error @pidx
						RETURN -1
					END
				END
	
				
				EXEC master..nq_time @mt output
				UPDATE	dbo.ViewHierarchy
				SET		ParentObjID = @grpobjid,
						ModificationTime = @mt
				FROM	#n_udv
				WHERE	ObjID = #n_udv.srvobjid
				AND		ViewID = @viewid
				AND		Status&0x08000000=0
				SELECT @myerror=@@ERROR, @myrowcount = @@ROWCOUNT
				IF (@myerror<>0)
				BEGIN
					ROLLBACK TRANSACTION UpdateDynamicViewExLoop
					RAISERROR('UpdateDynamicViewEx: failed to move serverobj under server group %d in view %d',10,-1,@grpobjid,@viewid)
					GOTO EndLoop
				END
				IF (@myrowcount <> 0 AND @nq_debug = 1)
				BEGIN
					select 'servers moved under the group %d:'=@grpobjid
					SELECT * 
					from dbo.ViewHierarchy h WITH (NOLOCK), #n_udv
					WHERE h.ObjID = #n_udv.srvobjid
				END
			END
			
			SELECT @nquery, @grpobjid, @nRowId
			SELECT @nRowId = @nRowId + 1, @startChk = @startChk - 1
		END
		
		COMMIT TRANSACTION UpdateDynamicViewExLoop
	END
	
	EndLoop:
	SELECT @Count = @Count - 1, @loopCount = @loopCount + 1
END

DROP TABLE #loop_sql
DROP TABLE #srv_udv_copy
DROP TABLE #rSQLGrp


DONE:
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


