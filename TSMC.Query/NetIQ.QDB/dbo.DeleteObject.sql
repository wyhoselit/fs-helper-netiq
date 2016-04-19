IF OBJECT_ID ( 'dbo.DeleteObject', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteObject]
GO


CREATE PROCEDURE [dbo].[DeleteObject]
	@objid int,
	@viewid int,
	@flag int, 
	@msremain int output,	
	@mslist varchar(255) output	
WITH ENCRYPTION
AS
BEGIN 
	
	SET NOCOUNT ON
	DECLARE @mapid				INT, 
			@rc					INT, 
			@typeid				INT, 
			@status				INT, 
			@level				INT, 
			@tmp				INT, 
			@mt					INT, 
			@t_viewid			INT, 
			@t_mapid			INT, 
			@rootsrvobjid		INT, 
			@viewrootobjid		INT,
			@t_viewrootobjid	INT,
			@stime				INT, 
			@pidx				INT,
			@myerror			INT, 
			@myrowcount			INT,
			@machineObjectID	INT,
			@retValue			INT
	EXEC master..nqp_sp_try 'DeleteObject', @pidx OUTPUT, @stime OUTPUT

	SELECT	@msremain	= 0, 
			@mslist		= '',
			@retValue	= -1	

	
	
	
	SELECT	@mapid			=	MapID,
			@viewrootobjid	=	RootObjID 
	FROM	dbo.Views (NOLOCK) 
	WHERE	ViewID	=	@viewid
	IF (@@ROWCOUNT <> 1 OR @@ERROR <> 0)
	BEGIN
		RAISERROR('DeleteObject: invalid viewid %d',18,-1,@viewid)
		GOTO ERROR_EXIT
	END

	SELECT	@status				=	Status, 
			@typeid				=	TypeID, 
			@rootsrvobjid		=	RootSrvObjID, 
			@machineObjectID	=	RootMachineObjID
	FROM	dbo.Object (NOLOCK)
	WHERE	ObjID				=	@objid 
	AND		Status&0x08000000	=	0
	IF (@@ROWCOUNT<>1)
	BEGIN
		RAISERROR('DeleteObject: invalid objid %d',18,-1,@objid)
		GOTO ERROR_EXIT
	END

	
	
	
	
	IF (@typeid <> 1 OR (@flag & 0x1 <> 1)) 
	BEGIN
		IF (EXISTS (SELECT ViewID FROM dbo.Views (NOLOCK) WHERE ViewID=@viewid AND (Name LIKE '{%}' )))
		BEGIN
			RAISERROR('DeleteObject: cannot delete dynamic custom view, viewid %d',18,-1,@viewid)
			GOTO ERROR_EXIT
		END
	END

	
	DECLARE	@nodelen	INT, 
			@NodeList	NVARCHAR(4000), 
			@retcode	INT, 
			@len		INT, 
			@NodeID		INT

	CREATE TABLE #tmp_NodeInfo (NodeList nvarchar(4000))
	IF (@machineObjectID = @objid)	
	BEGIN
		INSERT INTO #tmp_NodeInfo (NodeList)  
		EXEC dbo.GetClusterNodesMProperty @objid
		IF ((@@ROWCOUNT > 0)	
			And (@status & 0x01000000 = 0))	
		BEGIN
			RAISERROR('DeleteObject: cannot delete a physical node %d when it contains a valid virtual machine',18,-1,@objid)
			GOTO ERROR_EXIT
		END
	END	

	

	
	
	IF EXISTS (SELECT * FROM dbo.MonitoringPolicy WHERE ObjID = @objid)
	BEGIN
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('DeleteObject: failed in IF EXISTS (SELECT * FROM dbo.MonitoringPolicy WHERE ObjID = @objid)',18,-1)
			GOTO ERROR_EXIT
		END
		
		
		IF EXISTS (	SELECT	1 FROM dbo.ViewHierarchy V, dbo.Object O 
                    WHERE	V.ObjID = O.ObjID 
                    AND		O.ObjID =  @objid
                    AND		V.ParentObjID IS NULL
                    AND		O.Status & 0x08000000 = 0
                    AND		V.Status & 0x08000000 = 0)
		BEGIN
			SET @retValue = -1042
			RAISERROR('DeleteObject: Cannot delete view %d with monitoring policy',18,-1, @viewid)
			GOTO ERROR_EXIT
		END

		IF (@flag=1)
		BEGIN
			DECLARE @w_vksid int, @w_objid int
			DECLARE mp_del_cursor CURSOR FOR
				SELECT ObjID, VirtualKSID FROM dbo.MonitoringPolicy WHERE ObjID = @objid AND ViewID = @viewid
			OPEN mp_del_cursor
			FETCH NEXT FROM mp_del_cursor INTO @w_objid, @w_vksid
			WHILE (@@FETCH_STATUS = 0)
			BEGIN
				EXEC @rc = dbo.DeleteMonitoringPolicy @w_objid, @w_vksid
				IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
				BEGIN
					DEALLOCATE mp_del_cursor
					RAISERROR('DeleteObject: failed dbo.DeleteMonitoringPolicy',18,-1)
					GOTO ERROR_EXIT
				END
				FETCH NEXT FROM mp_del_cursor INTO @w_objid, @w_vksid
			END
			DEALLOCATE mp_del_cursor
		END
		ELSE
		BEGIN
			SET @retValue = -1040
			RAISERROR('DeleteObject: one or more monitoring policy is still attached to objid %d', 18,-1,@objid)
			GOTO ERROR_EXIT
		END
	END
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('DeleteObject: failed in IF EXISTS (SELECT * FROM dbo.MonitoringPolicy WHERE ObjID = @objid)',18,-1)
		GOTO ERROR_EXIT
	END

	
	

	CREATE TABLE #objDelete (objid int, status int NULL)
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('DeleteObject: failed to create #objDelete',18,-1)
		GOTO ERROR_EXIT
	END

	CREATE TABLE #jobRestart (jobid int)
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('DeleteObject: failed to create #jobRestart',18,-1)
		GOTO ERROR_EXIT
	END

	CREATE TABLE #jobDelete (jobid int, status int)
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('DeleteObject: failed to create #jobDelete',18,-1)
		GOTO ERROR_EXIT
	END

	CREATE TABLE #tmp2 (id int, lev int NULL, status int NULL)
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('DeleteObject: failed to create #tmp2',18,-1)
		GOTO ERROR_EXIT
	END

	
	
	
	CREATE TABLE #machUndelete (objid int, status int)
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('DeleteObject: failed to create #machUndelete',18,-1)
		GOTO ERROR_EXIT
	END

	
	
	IF( (@typeid IN (SELECT TypeID From fnListAllMachineType(0)))
		AND @mapid IS NULL)
	BEGIN
		
		INSERT	#objDelete (objid, status)
		SELECT	O.ObjID, 
				CASE WHEN O.TypeID in (SELECT TypeID From dbo.fnListAllMachineType(0))
					 
					THEN CASE WHEN O.Status&2=2 THEN 3 ELSE 1 END 
					ELSE 0 
				END
		FROM	dbo.Object O (NOLOCK), dbo.ViewHierarchy V (NOLOCK)
		WHERE	O.RootMachineObjID	=	@objid
		AND		O.Status&0x08000000	=	0
		AND		O.ObjID				=	V.ObjID
		AND		V.Status&0x08000000	=	0
		AND		V.ViewID			=	@viewid
		IF (@@ERROR<>0)
		BEGIN
			RAISERROR('DeleteObject: failed to insert #objDelete from Object',18,-1)
			GOTO ERROR_EXIT
		END

	
	
	END
	ELSE
	BEGIN
		
		INSERT INTO #tmp2 (id, lev) VALUES (@objid, 1)
		SELECT @level = 1
		WHILE @level > 0
		BEGIN
			IF EXISTS (SELECT * FROM #tmp2 WHERE lev = @level)
			BEGIN
				SELECT @tmp = id
				FROM #tmp2
				WHERE lev = @level

				INSERT #objDelete (objid)
				SELECT id FROM #tmp2 WHERE lev = @level AND id = @tmp
				
				DELETE #tmp2
				WHERE lev = @level AND id = @tmp
				
				INSERT #tmp2 (id, lev)
				SELECT ObjID, @level+1
				FROM dbo.ViewHierarchy (NOLOCK)
				WHERE ParentObjID = @tmp
				AND ViewID = @viewid
				AND Status & 0x08000000=0
				IF	@@ROWCOUNT > 0
					SELECT @level = @level + 1
			END
			ELSE
				SELECT @level = @level -1
		END
	
		
		
		UPDATE	#objDelete
		SET		#objDelete.status = CASE 
										WHEN O.TypeID IN (SELECT TypeID From dbo.fnListAllMachineType(0))
											
										THEN CASE WHEN O.Status&2=2 THEN 3 ELSE 1 END ELSE 0 
									END
		FROM	dbo.Object O (NOLOCK)
		WHERE	#objDelete.objid = O.ObjID
		AND		O.Status & 0x08000000=0
		IF (@@ERROR<>0)
		BEGIN
			RAISERROR('DeleteObject: failed to update #objDelete',18,-1)
			GOTO ERROR_EXIT
		END
	
	
	END

	IF (@objid = 1)
	BEGIN
		DELETE #objDelete WHERE objid = 1
		IF (@@ERROR<>0)
		BEGIN
			RAISERROR('DeleteObject: failed to delete @objid=1 from #objDelete',18,-1)
			GOTO ERROR_EXIT
		END
	
	
	END

	
	IF (@objid = @viewrootobjid)
		AND (EXISTS (SELECT ObjID FROM dbo.MonitoringPolicy (NOLOCK) WHERE ViewID=@viewid AND ObjID=@viewrootobjid))
		AND (EXISTS (SELECT objid FROM #objDelete WHERE objid=@viewrootobjid))
	BEGIN
		SELECT @msremain = @msremain | 2
		DELETE #objDelete WHERE objid=@objid
		IF (@@ERROR<>0)
		BEGIN
			RAISERROR('DeleteObject: failed to delete view root obj that has policy from #objDelete, objid=%d',18,-1,@objid)
			GOTO ERROR_EXIT
		END
	
	
	END

	IF (@mapid IS NULL)
	BEGIN
		
	

	
	

		IF (@viewid<>0 AND (SELECT COUNT(*) FROM #objDelete WHERE status<>0)>0)
		BEGIN
			
			
			
				INSERT #machUndelete (objid, status)	
			SELECT DISTINCT #objDelete.objid, #objDelete.status
			FROM #objDelete, dbo.Object O (NOLOCK), dbo.ViewHierarchy V (NOLOCK)
			WHERE #objDelete.objid = O.RootMachineObjID
			AND #objDelete.status<>0
			AND O.Status&0x08000000=0
			AND O.ObjID = V.ObjID
			AND V.Status&0x08000000=0
			AND V.ViewID<>@viewid
			AND V.ViewID<>0
			AND V.ViewID IN (SELECT ViewID FROM dbo.Views WHERE MapID IS NULL)
			IF (@@ERROR<>0)
			BEGIN
				RAISERROR('DeleteObject: failed to insert #machUndelete',18,-1)
				GOTO ERROR_EXIT
			END

			INSERT	#machUndelete (objid, status)	
			SELECT	#objDelete.objid, #objDelete.status
			FROM	#objDelete
			WHERE	#objDelete.status = 3
			AND		#objDelete.objid NOT IN (SELECT objid FROM #machUndelete)
			IF (@@ERROR<>0)
			BEGIN
				RAISERROR('DeleteObject: failed to insert ms mach to #machUndelete',18,-1)
				GOTO ERROR_EXIT
			END
		END

		IF (@viewid = 0)
		BEGIN
			INSERT #machUndelete (objid, status)
			SELECT objid, status FROM #objDelete WHERE status=3
			IF (@@ERROR<>0)
			BEGIN
				RAISERROR('DeleteObject: failed to insert ms mach to #machUndelete',18,-1)
				GOTO ERROR_EXIT
			END

			IF (SELECT COUNT(*) FROM #machUndelete)>0
				SELECT @msremain = @msremain | 1
		END
	END

	

	TRUNCATE TABLE #tmp2
	INSERT	#tmp2 (id, lev, status)
	SELECT DISTINCT J.JobID, 0, J.Status
	FROM	dbo.Job J (NOLOCK), dbo.JobObject O (NOLOCK), #objDelete T
	WHERE	T.objid				=	O.TargetObjID
	AND		O.JobID				=	J.JobID
	AND		J.Status&0x08000000	=	0
	AND		J.ParentJobID IS NOT NULL
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('DeleteObject: failed to insert #jobDelete',18,-1)
		GOTO ERROR_EXIT
	END

	

	
	
	
	
	
	
	
	
	
	
	

	UPDATE	#tmp2
	SET		lev = 1
	FROM	dbo.JobObject B
	WHERE	#tmp2.id			=	B.JobID
	AND		B.Status&0x08000000	=	0
	AND		B.TargetObjID NOT IN (SELECT objid FROM #objDelete)
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('DeleteObject: failed to update #tmp2 to identify partial JobObject in #objDelete',18,-1)
		GOTO ERROR_EXIT
	END

	INSERT	#jobRestart (jobid)
	SELECT	id
	FROM	#tmp2
	WHERE	lev	=	1 
	AND		status&0xFF=1
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('DeleteObject: failed to insert #jobRestart from #tmp2',18,-1)
		GOTO ERROR_EXIT
	END

	INSERT	#jobDelete (jobid, status)
	SELECT	id, status
	FROM	#tmp2
	WHERE	lev	=	0
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('DeleteObject: failed to insert #jobDelete from #tmp2',18,-1)
		RETURN -1
	END

	
	
	
	IF (@flag & 0x1 <> 1)      
	BEGIN
		
		IF EXISTS (SELECT jobid FROM #jobDelete WHERE status&0xFF=1 OR status&0xFF=2 OR status&0xFF=8)
		BEGIN
			SET @retValue = -1040
			RAISERROR('DeleteObject: There is at least one pending/running job to be deleted, objid %d', 18,-1,@objid)
		END

		IF EXISTS (SELECT jobid FROM #jobRestart)
		BEGIN
			SET @retValue = -1040
			RAISERROR('DeleteObject: There is at least one pending/running job to be restarted, objid %d', 18,-1,@objid)
		END

		IF EXISTS (SELECT DataID
			FROM dbo.DataHeader D (NOLOCK), #jobDelete T
			WHERE D.JobID = T.jobid AND T.status&0xFF=1 OR T.status&0xFF=2 OR T.status&0xFF=8)
		BEGIN
			SET	@retValue = -1040
			RAISERROR('DeleteObject: There is at least one graph collected against the subtree rooted at objid %d', 18,-1,@objid)
		END

		EXEC master..nqp_sp_done @pidx, @stime
		RETURN 0
	END

	BEGIN TRANSACTION 
	
	
	
	
	
	
	
	EXEC master..nq_time @mt out
	
	DELETE dbo.DiscoveryChecksum WHERE RootMachineObjID = @machineObjectID 
	IF	(@@ERROR <> 0)
	BEGIN
		RAISERROR('DeleteObject: failed to remove the Discovery checksum info for MachineObjID = %d',18,-1,@machineObjectID)
		GOTO ERROR_EXIT
	END
	
	
	IF @viewid = 0 
	BEGIN
		DELETE	dbo.Version 
		WHERE	MachineName	=	(SELECT Name 
								FROM	dbo.Object (NOLOCK)
								WHERE	ObjID		=	@objid)
		AND		Component	<>	'Repository'
	END
	ELSE
	BEGIN
		DELETE	dbo.Version 
		WHERE	MachineName	=	(SELECT Name 
								FROM	dbo.Object (NOLOCK)
								WHERE	ObjID		=	@objid)
		AND		Component	=	(SELECT Name FROM Views WHERE ViewID = @viewid)		
	END
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('DeleteObject: failed to remove Version, machine obj %d.',18,-1,@tmp)
		GOTO ERROR_EXIT
	END

	IF (@mapid IS NOT NULL)
	BEGIN
		
		
		
		
		
		
		
		UPDATE	dbo.ViewServerObject
		SET		dbo.ViewServerObject.Status = dbo.ViewServerObject.Status | 0x08000000,
				ModificationTime=@mt
		FROM	#objDelete
		WHERE	#objDelete.objid = dbo.ViewServerObject.SrvObjID
		AND		dbo.ViewServerObject.ViewID = @viewid
		AND		dbo.ViewServerObject.Status & 0x08000000 = 0
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('DeleteObject: failed to mark-delete ViewServerObject, sub-view %d',18,-1,@viewid)
			GOTO ERROR_EXIT
		END

		EXEC master..nq_time @mt out

		UPDATE	dbo.ViewHierarchy
		SET		dbo.ViewHierarchy.Status = dbo.ViewHierarchy.Status | 0x08000000,
				ModificationTime	=	@mt
		FROM	#objDelete
		WHERE	#objDelete.objid = dbo.ViewHierarchy.ObjID 
		AND		dbo.ViewHierarchy.ViewID = @viewid
		AND		dbo.ViewHierarchy.Status & 0x08000000 = 0
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('DeleteObject: failed to mark-delete ViewHierarchy, sub-view %d',18,-1,@viewid)
			GOTO ERROR_EXIT
		END

		
		EXEC master..nq_time @mt out
		UPDATE	dbo.Job
		SET		dbo.Job.ModificationTime = @mt
		FROM	#jobDelete
		WHERE	dbo.Job.JobID = #jobDelete.jobid
		AND		dbo.Job.Status & 0x08000000 = 0
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('DeleteObject: failed to set Job.ModificationTime, sub-view %d',18,-1,@viewid)
			GOTO ERROR_EXIT
		END

		
		EXEC master..nq_time @mt out
		UPDATE	dbo.Event
		SET		dbo.Event.ModificationTime = @mt
		FROM	#objDelete
		WHERE	dbo.Event.ObjID = #objDelete.objid
		AND		dbo.Event.ParentEventID IS NOT NULL
		AND		dbo.Event.Status & 0x80000000 = 0
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('DeleteObject: failed to set Event.ModificationTime, sub-view %d',18,-1,@viewid)
			GOTO ERROR_EXIT
		END

		
		EXEC master..nq_time @mt out
		UPDATE	dbo.modtime
		SET		del=CASE WHEN @mt>del THEN @mt ELSE del END
		WHERE	tabid=4 
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('DeleteObject: failed to update modtime',18,-1)
			GOTO ERROR_EXIT
		END

		UPDATE	o
		SET		o.Status = o.Status | 0x08000000,
				o.ModificationTime = @mt
		FROM	dbo.Object o, #objDelete d, dbo.ViewHierarchy v
		WHERE	o.ObjID		= d.objid
		AND		o.TypeID	= 1
		AND		o.Status & 0x08000000 = 0
		
		
		
		AND		o.ObjID		= v.ObjID
		AND		v.ViewID	= @viewid
		
		
		

		GOTO REMOVEVIEW	
	END

	
	
	

	
	

	IF (@typeid = 1 OR @objid = @rootsrvobjid)
	BEGIN
		
		
		IF EXISTS (SELECT ServerName FROM dbo.DeletedObject(NOLOCK))
		BEGIN
			DELETE dbo.DeletedObject
			WHERE dbo.DeletedObject.ServerName IN (
							SELECT DISTINCT O.Name
							FROM #objDelete, dbo.Object O (NOLOCK), dbo.ViewServerObject V (NOLOCK)
							WHERE #objDelete.objid = V.SrvObjID
							AND V.SrvObjID = O.ObjID
							AND V.ViewID = @viewid
							AND V.Status&0x08000000 = 0
			
							AND dbo.DeletedObject.ServerName = O.Name	
			)
			IF (@@ERROR <> 0)
			BEGIN
				RAISERROR('DeleteObject: failed to delete DeletedObject',18,-1)
				GOTO ERROR_EXIT
			END
		END
	END
	ELSE
	BEGIN
		IF (@flag&2 = 2)
		BEGIN
			
			
			IF EXISTS (SELECT ServerName FROM dbo.DeletedObject)
			BEGIN
				DELETE dbo.DeletedObject
				FROM (	SELECT	DISTINCT O2.Name, P.ValueStr
						FROM	#objDelete, dbo.Object O1 , dbo.Object O2 , dbo.ObjectProp P 
						WHERE	#objDelete.objid	=	O1.ObjID
						AND		O1.RootSrvObjID		=	O2.ObjID
						AND		#objDelete.objid	=	P.ObjID
						AND		P.Name				=	'FullObjPath'
						AND		P.Status			=	1	
					) AS X (name, fullobjpath)
				WHERE	dbo.DeletedObject.ServerName	=	X.name
				AND		dbo.DeletedObject.FullObjPath	=	X.fullobjpath
				IF (@@ERROR != 0)
				BEGIN
					RAISERROR('DeleteObject: failed to delete DeletedObject',18,-1)
					GOTO ERROR_EXIT
				END
			END
			
			
			INSERT	dbo.DeletedObject (ServerName, FullObjPath)
			SELECT	DISTINCT O2.Name, P.ValueStr
			FROM	#objDelete, dbo.Object O1 , dbo.Object O2 , dbo.ObjectProp P
			WHERE	#objDelete.objid	=	O1.ObjID
			AND		O1.RootSrvObjID		=	O2.ObjID
			AND		#objDelete.objid	=	P.ObjID
			AND		P.Name				=	'FullObjPath'
			AND		P.Status			=	1	
			IF (@@ERROR != 0)
			BEGIN
				RAISERROR('DeleteObject: failed to insert DeletedObject',18,-1)
				GOTO ERROR_EXIT
			END
		END
	END

	

	EXEC master..nq_time @mt out

	UPDATE	dbo.ViewServerObject
	SET		dbo.ViewServerObject.Status = dbo.ViewServerObject.Status | 0x08000000,
			ModificationTime	=	@mt
	FROM	#objDelete
	WHERE	#objDelete.objid	=	 dbo.ViewServerObject.SrvObjID
	AND		dbo.ViewServerObject.Status & 0x08000000 = 0
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('DeleteObject: failed to mark-delete ViewServerObject, viewid %d',18,-1,@viewid)
		GOTO ERROR_EXIT
	END

	
	IF ((SELECT COUNT(*) FROM #machUndelete)>0)
	BEGIN
		
		UPDATE	dbo.ViewServerObject
		SET		dbo.ViewServerObject.Status = dbo.ViewServerObject.Status & 0xF7FFFFFF,
				ModificationTime=@mt
		FROM	#machUndelete
		WHERE	#machUndelete.objid = dbo.ViewServerObject.SrvObjID
		AND		dbo.ViewServerObject.ViewID = 0	
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('DeleteObject: failed to unmark-delete ViewServerObject, viewid %d',18,-1,@viewid)
			GOTO ERROR_EXIT
		END
	END

	

	EXEC master..nq_time @mt out

	UPDATE	dbo.ViewHierarchy
	SET		dbo.ViewHierarchy.Status = dbo.ViewHierarchy.Status | 0x08000000,
			ModificationTime=@mt
	FROM	#objDelete
	WHERE	#objDelete.objid = dbo.ViewHierarchy.ObjID
	AND		dbo.ViewHierarchy.Status & 0x08000000 = 0
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('DeleteObject: failed to mark-delete ViewHierarchy, Apps-viewid %d',18,-1,@viewid)
		GOTO ERROR_EXIT
	END

	
	IF ((SELECT COUNT(*) FROM #machUndelete)>0)
	BEGIN
		
		UPDATE	dbo.ViewHierarchy
		SET		dbo.ViewHierarchy.Status = dbo.ViewHierarchy.Status & 0xF7FFFFFF,
				ModificationTime=@mt
		FROM	#machUndelete
		WHERE	#machUndelete.objid = dbo.ViewHierarchy.ObjID
		AND		dbo.ViewHierarchy.ViewID = 0	
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('DeleteObject: failed to unmark-delete ViewHierarchy, Apps-viewid %d',18,-1,@viewid)
			GOTO ERROR_EXIT
		END

		
		IF (@viewid = 0)
		BEGIN
			
			UPDATE	dbo.ViewHierarchy
			SET		dbo.ViewHierarchy.ParentObjID = 1
			WHERE	dbo.ViewHierarchy.ViewID = 0
			AND		dbo.ViewHierarchy.Status & 0x08000000 = 0
			AND		dbo.ViewHierarchy.ObjID IN
									(SELECT DISTINCT A.objid
									FROM #machUndelete A, dbo.ViewHierarchy B (NOLOCK), dbo.ViewHierarchy C (NOLOCK)
									WHERE B.ViewID = 0
									AND C.ViewID = 0
									AND A.objid = B.ObjID
									AND B.ParentObjID = C.ObjID
									AND B.Status & 0x08000000 = 0 
									AND C.Status & 0x08000000 = 0x08000000)
			IF (@@ERROR <> 0)
			BEGIN
				RAISERROR('DeleteObject: failed to move ms machine under root of master view',18,-1)
				GOTO ERROR_EXIT
			END
		END
	END

	
	

	
	
	
	TRUNCATE TABLE #tmp2

	EXEC dbo.GetGlobalPref 67, @rc output
	IF (@rc = 0) GOTO DO_DATA

	INSERT	#tmp2 (id) 
	SELECT	DISTINCT EventID 
	FROM	dbo.Event E, #objDelete O 
	WHERE	O.objid = E.ObjID 
	AND		E.Status&0x80000000=0
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('DeleteObject: failed to insert events to be deleted',18,-1)
		GOTO ERROR_EXIT
	END

	

	EXEC master..nq_time @mt out

	IF (SELECT COUNT(*) FROM #tmp2)>0
	BEGIN
		UPDATE	dbo.Event
		SET		dbo.Event.Status = dbo.Event.Status | 0x80000000,
				ModificationTime=@mt
		FROM	#tmp2
		WHERE	#tmp2.id = dbo.Event.EventID 
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('DeleteObject: failed to mark events to be deleted',18,-1)
			GOTO ERROR_EXIT
		END
	END

DO_DATA:
	
	
	
	TRUNCATE TABLE #tmp2

	EXEC dbo.GetGlobalPref 68, @rc output
	IF	(@rc = 0) GOTO DO_JOB

	INSERT	#tmp2 (id)	
	SELECT	DataID 
	FROM	dbo.DataHeader D (NOLOCK), #jobDelete J 
	WHERE	J.jobid=D.JobID
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('DeleteObject: failed to insert dataids to be deleted',18,-1)
		GOTO ERROR_EXIT
	END

	

	IF (SELECT COUNT(*) FROM #tmp2)>0
	BEGIN
		DELETE	dbo.DataLogon
		FROM	#tmp2
		WHERE	#tmp2.id = dbo.DataLogon.DataID
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('DeleteObject: failed to delete DataLogon associated with objid %d',18,-1, @objid)
			GOTO ERROR_EXIT
		END
		
		
		
		UPDATE	dbo.DataHeader 
        SET		dbo.DataHeader.Status = dbo.DataHeader.Status | 0x08000000,
		
				dbo.DataHeader.StreamID = CASE WHEN dbo.DataHeader.StreamID > 900000000 THEN dbo.DataHeader.StreamID ELSE dbo.DataHeader.StreamID + @mt END
		FROM	#tmp2
		WHERE	#tmp2.id = dbo.DataHeader.DataID 
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('DeleteObject: failed to mark delete DataHeader associated with objid %d',18,-1, @objid)
			GOTO ERROR_EXIT
		END
	END

DO_JOB:
	
	
	

	IF (SELECT COUNT(*) FROM #jobDelete)> 0
	BEGIN
		
		INSERT	dbo.DeletedMachJob (JobID,MachineName,MachID,MachStatus,JobStatus,PrimaryMS,SecondaryMS)
		SELECT	T.jobid,O.Name,O.ObjID,O.Status|0x08000000,J.Status,NULL,NULL
		FROM	#jobDelete T, dbo.Job J, dbo.Object O
		WHERE	T.jobid = J.JobID 
		AND		J.MachineObjID = O.ObjID 
		AND		(J.Status&0x00000001=0x00000001 OR J.Status&0x00000002=0x00000002)
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('DeleteObject: failed to INSERT dbo.DeletedMachJob',18,-1)
			GOTO ERROR_EXIT
		END
		
		UPDATE	dbo.DeletedMachJob
		SET		PrimaryMS = O.Name
		FROM	#jobDelete T, dbo.Object O, dbo.MSDesignation M, dbo.MSStatus S
		WHERE	T.jobid = dbo.DeletedMachJob.JobID 
		AND		dbo.DeletedMachJob.MachID = M.MachineObjID 
		AND		M.PrimaryMSID = S.MSID 
		AND		S.MachineObjID = O.ObjID
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('DeleteObject: failed to UPDATE dbo.DeletedMachJob',18,-1)
			GOTO ERROR_EXIT
		END

		UPDATE	dbo.DeletedMachJob
		SET		SecondaryMS = O.Name
		FROM	#jobDelete T, dbo.Object O, dbo.MSDesignation M, dbo.MSStatus S
		WHERE	T.jobid = dbo.DeletedMachJob.JobID 
		AND		dbo.DeletedMachJob.MachID = M.MachineObjID 
		AND		M.SecondaryMSID = S.MSID 
		AND		S.MachineObjID = O.ObjID
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('DeleteObject: failed to UPDATE dbo.DeletedMachJob',18,-1)
			GOTO ERROR_EXIT
		END

		
	
		
	
		DECLARE	@del_job_id		int
		DECLARE	@del_job_status	int

		DECLARE	del_job_cursor CURSOR FOR
			SELECT	jobid, status
			FROM	#jobDelete

		OPEN	del_job_cursor
	
		SET	@del_job_id		= 0
		SET	@del_job_status	= 0

		FETCH NEXT FROM del_job_cursor INTO @del_job_id, @del_job_status
		
		WHILE (@@FETCH_STATUS = 0)
		BEGIN
			IF (@del_job_status & 0x00000004 = 0x00000004) 
			BEGIN
				
				EXEC @rc = dbo.del_childjob @del_job_id, 1
				IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
				BEGIN
					CLOSE		del_job_cursor 
					DEALLOCATE	del_job_cursor
					RAISERROR('DeleteObject: failed del_childjob',18,-1)
					GOTO ERROR_EXIT
				END
			END
			ELSE
			BEGIN
				
				UPDATE	dbo.Job
				SET		Status = 0x00000108, 
						ModificationTime = @mt
				WHERE	dbo.Job.JobID = @del_job_id
				IF (@@ERROR<>0)
				BEGIN
					CLOSE		del_job_cursor 
					DEALLOCATE	del_job_cursor
					RAISERROR('DeleteObject: failed UPDATE	dbo.Job',18,-1)
					GOTO ERROR_EXIT
				END
			END
			
			SET	@del_job_id		= 0
			SET	@del_job_status	= 0
		
			FETCH NEXT FROM del_job_cursor INTO @del_job_id, @del_job_status
		END
		CLOSE		del_job_cursor 
		DEALLOCATE	del_job_cursor
	
		TRUNCATE TABLE	#jobDelete
		
	END
	
	
	
	
	EXEC master..nq_time @mt out

	IF (SELECT COUNT(*) FROM #jobRestart)>0
	BEGIN
		
		TRUNCATE TABLE #tmp2
		INSERT	#tmp2 (id, lev)
		SELECT	TargetObjID, COUNT(TargetObjID)
		FROM	#jobRestart, dbo.JobObject
		WHERE	#jobRestart.jobid = dbo.JobObject.JobID
		
		AND		dbo.JobObject.Status & 0x08000000 = 0
		GROUP BY TargetObjID
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('DeleteObject: failed to aggregrate Object.JobCount for #jobRestart, objid=%d, viewid=%d',18,-1, @objid,@viewid)
			GOTO ERROR_EXIT
		END

		
		UPDATE	dbo.JobObject
		SET		dbo.JobObject.Status = dbo.JobObject.Status | 0x08000000,
				dbo.JobObject.ModificationTime = @mt
		FROM	#objDelete
		WHERE	dbo.JobObject.TargetObjID = #objDelete.objid AND dbo.JobObject.Status & 0x08000000=0
		IF (@@ERROR<>0)
		BEGIN
			RAISERROR('DeleteObject: failed to mark-delete JobObject, objid %d',18,-1, @objid)
			GOTO ERROR_EXIT
		END

		

		UPDATE	dbo.Object
		SET		JobCount=CASE WHEN (JobCount-lev)>0 THEN JobCount-lev ELSE 0 END
		FROM	#tmp2
		WHERE	dbo.Object.ObjID = #tmp2.id
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('DeleteObject: failed to update Object.JobCount for #jobRestart, objid=%d, viewid=%d',18,-1, @objid,@viewid)
			GOTO ERROR_EXIT
		END

		
		UPDATE	dbo.Job
		SET		Status = (Status & 0x0FFFF000) |0x10000008, 
				ModificationTime=@mt
		FROM	#jobRestart B
		WHERE	dbo.Job.JobID = B.jobid
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('DeleteObject: failed to set job restart bit for #jobRestart, objid=%d, viewid=%d',18,-1, @objid, @viewid)
			GOTO ERROR_EXIT
		END
	END

	
	
	
	TRUNCATE TABLE #tmp2
	INSERT	#tmp2 (id) 
	SELECT	#objDelete.objid 
	FROM	#objDelete
	WHERE	status <> 0 AND #objDelete.objid NOT IN (SELECT objid FROM #machUndelete)
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('DeleteObject: failed to insert machine obj',18,-1)
		GOTO ERROR_EXIT
	END

	

NEXTMACHINE:
	SELECT @tmp = NULL
	SET ROWCOUNT 1
	SELECT @tmp = id FROM #tmp2
	SET ROWCOUNT 0
	IF	(@tmp IS NOT NULL)
	BEGIN
		DELETE dbo.KPW WHERE MachineObjID=@tmp
		IF (@@ERROR<>0)
		BEGIN
			RAISERROR('DeleteObject: failed to remove KPW, machine objid %d', 18, -1, @tmp)
			GOTO ERROR_EXIT
		END

		DELETE dbo.SExRight WHERE MachineObjID=@tmp
		IF(@@ERROR<>0)
		BEGIN
			RAISERROR('DeleteObject: failed to remove SExRight, machine objid %d',18,-1,@tmp)
			GOTO ERROR_EXIT
		END

		DELETE dbo.MCVersLang WHERE MCMachineObjID=@tmp
		IF	(@@ERROR <> 0)
		BEGIN
			RAISERROR('DeleteObject: failed to remove MCVersLang, machine objid %d',18,-1,@tmp)
			GOTO ERROR_EXIT
		END

		DELETE dbo.machineinfo WHERE objid=@tmp
		IF (@@ERROR<>0)
		BEGIN
			RAISERROR('DeleteObject: failed to remove machineinfo, machine obj %d.',18,-1,@tmp)
			GOTO ERROR_EXIT
		END

		DELETE dbo.timezone WHERE objid=@tmp
		IF (@@ERROR<>0)
		BEGIN
			RAISERROR('DeleteObject: failed to remove timezone, machine obj %d.',18,-1,@tmp)
			GOTO ERROR_EXIT
		END



		DELETE #tmp2 WHERE id = @tmp
		GOTO NEXTMACHINE
	END

	EXEC master..nq_time @mt output

	UPDATE	dbo.Object 
	SET		dbo.Object.Status = dbo.Object.Status | 0x08000000,
			JobCount = 0,
			C1EventCount = 0,
			C2EventCount = 0,
			C3EventCount = 0,
			C4EventCount = 0,
			QDW_Flag = NULL  
	FROM	#objDelete
	WHERE	#objDelete.objid = dbo.Object.ObjID 
	AND		dbo.Object.Status&0x08000000=0
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('DeleteObject: failed to mark-delete Object, objid %d',18,-1,@objid)
		GOTO ERROR_EXIT
	END

	
	UPDATE	dbo.Object
	SET		Status = Status|0x02000000
	WHERE	ObjID IN (SELECT A.RootMachineObjID FROM dbo.Object A, #objDelete B WHERE A.ObjID = B.objid)
	IF (@@ERROR <> 0)
	BEGIN
		exec master..nqp_sp_error @pidx
		ROLLBACK TRANSACTION DeleteObject
		RAISERROR('DeleteObject: failed to mark-delete Object for DynView, objid %d',18,-1,@objid)
		RETURN -1
	END
	
	IF ((SELECT COUNT(*) FROM #machUndelete)>0)
	BEGIN
		
		UPDATE	dbo.Object 
		SET		dbo.Object.Status = dbo.Object.Status & 0xF7FFFFFF
		FROM	#machUndelete
		WHERE	#machUndelete.objid = dbo.Object.ObjID	
		IF (@@ERROR <> 0)
		BEGIN
			exec master..nqp_sp_error @pidx
			ROLLBACK TRANSACTION DeleteObject
			RAISERROR('DeleteObject: failed to unmark-delete Object, objid %d',18,-1,@objid)
			RETURN -1
		END
	END

	
	
	

	
	
	
	
	
	DECLARE @oldlen int
	IF ((@machineObjectID = @objid) AND Exists(SELECT count(*) from #tmp_NodeInfo ))	
	BEGIN		
		SELECT	@nodelen = DataLength(NodeList) from #tmp_NodeInfo 
		SELECT	@NodeList = NodeList From #tmp_NodeInfo 
		SET		@nodelen = Len (@NodeList)
		SET		@len =	CharIndex ( N'[$delimiter$]' , @NodeList)

		IF @len =0	
		BEGIN
			DECLARE @Node int
			SET @Node=Cast( @NodeList as Int)
			
			EXEC @rc =dbo.SetClusterNodesMProperty  @Node, NULL
			IF (@@ERROR <> 0 OR @rc <>0 )
			BEGIN
				RAISERROR('ClusterUpdateMDEntry: Failed to update Metadata for (%d NULL)',18,-1,@NodeID)
				GOTO ERROR_EXIT
			END	
		END

		WHILE (@len > 0 AND @len is not null)
		BEGIN
			SELECT	@NodeID = Cast(LEFT( @NodeList, @len-1) AS int)
			EXEC @retcode = dbo.ClusterUpdateMDEntry @NodeID, @objid
			IF (@retcode<0 OR @@ERROR<>0)
			BEGIN
				RAISERROR('DeleteObject: failed to Update virtual machine %d''s MetaData Entry for node %d',18,-1,@objid, @NodeID)
				GOTO ERROR_EXIT
			END
			SET @oldlen = @len

			IF (@nodelen =0)
				GOTO OUTSITE
			
			SET @len =CharIndex ( N'[$delimiter$]' , @NodeList, @len+1)
			IF @len =0 
			BEGIN
				SET @NodeList = Right( @NodeList, @nodelen- (@oldlen+12))
				SET @nodelen = 0
				SET @len = Len (@NodeList)+1
			END
			ELSE
			Begin
				
				SET @NodeList = Right( @NodeList, @nodelen-@len )
				SET @len = 13 
				SET @nodelen = Len (@NodeList)
			END
		END

OUTSITE:
		
		
		EXEC @rc =dbo.SetClusterNodesMProperty  @objid, NULL
		IF (@@ERROR <> 0 OR @rc <>0 )
		BEGIN
			SET @retValue = -2
			RAISERROR('ClusterUpdateMDEntry: Failed to update Metadata for (%d NULL)',18,-1,@NodeID)
			GOTO ERROR_EXIT
		END	
	END
	
	
	
	

REMOVEVIEW:
	
	
	

	
	
	

	EXEC master..nq_time @mt out

	BEGIN
		
		

		
		CREATE TABLE #deletedview (viewid int NOT NULL)
		IF (@@ERROR<>0)
		BEGIN
			RAISERROR('DeleteObject: failed to create #deletedview',18,-1)
			GOTO ERROR_EXIT  
		END

	

		CREATE TABLE #tmpview (viewid int NOT NULL, mapid int NULL, viewrootobjid int NOT NULL)
		IF (@@ERROR<>0)
		BEGIN
			RAISERROR('DeleteObject: failed to create #tmpview',18,-1)
			GOTO ERROR_EXIT
		END

		IF (@viewid <> 0)
		BEGIN
			
			INSERT #tmpview (viewid, mapid, viewrootobjid)
			VALUES (@viewid, @mapid, @viewrootobjid)
			IF (@@ERROR<>0)
			BEGIN
				RAISERROR('DeleteObject: failed to insert #tmpview',18,-1)
				GOTO ERROR_EXIT
			END
			IF (@mapid IS NULL)
			BEGIN
				
				INSERT #tmpview (viewid, mapid, viewrootobjid)
				SELECT ViewID, MapID, RootObjID FROM dbo.Views WHERE ViewID <> @viewid AND MapID = @viewid
				IF (@@ERROR<>0)
				BEGIN
					RAISERROR('DeleteObject: failed to insert #tmpview',18,-1)
					GOTO ERROR_EXIT
				END
			END
		END
		ELSE
		BEGIN
			
			INSERT #tmpview (viewid, mapid, viewrootobjid)
			SELECT ViewID, MapID, RootObjID FROM dbo.Views WHERE ViewID <> 0
			IF (@@ERROR<>0)
			BEGIN
				RAISERROR('DeleteObject: failed to insert #tmpview',18,-1)
				GOTO ERROR_EXIT
			END
		END

NEXTVIEW:

		
		DELETE #tmpview 
		WHERE viewid IN (SELECT ViewID FROM dbo.Query (NOLOCK))
		IF (@@ERROR<>0)
		BEGIN
			RAISERROR('DeleteObject: failed to insert #tmpview',18,-1)
			GOTO ERROR_EXIT
		END

		
		SELECT @t_viewid = NULL
		SET ROWCOUNT 1
		SELECT @t_viewid=viewid, @t_mapid=mapid, @t_viewrootobjid=viewrootobjid FROM #tmpview
		SET ROWCOUNT 0

		IF (@t_viewid IS NOT NULL)
		BEGIN
			SELECT	@rc = COUNT(*) 
			FROM	dbo.ViewHierarchy (NOLOCK)
			WHERE	ViewID = @t_viewid 
			AND		Status & 0x08000000 = 0
			
			SELECT	@tmp = TypeID 
			FROM	dbo.Object  (NOLOCK)
			WHERE	ObjID = (SELECT ObjID 
			FROM	dbo.ViewHierarchy  (NOLOCK)
			WHERE	ViewID = @t_viewid 
			AND		ParentObjID IS NULL 
			AND		Status & 0x08000000=0)

			IF (@rc = 0	
				OR ((
				(@rc = 1 AND @tmp = 1)		
				OR
				(@t_mapid IS NOT NULL AND EXISTS (SELECT viewid FROM #deletedview WHERE viewid=@t_viewid))	
				)
				AND NOT EXISTS (SELECT ObjID FROM dbo.MonitoringPolicy (NOLOCK) WHERE ViewID=@t_viewid AND ObjID=@t_viewrootobjid)
			)
			)
			BEGIN
				
				IF (@t_mapid IS NOT NULL)
				BEGIN
					INSERT #deletedview (viewid) VALUES (@t_viewid)
					IF (@@ERROR<>0)
					BEGIN
						RAISERROR('DeleteObject: failed to insert #deletedview',18,-1)
						GOTO ERROR_EXIT
					END
				END

				EXEC master..nq_time @mt out

				
				UPDATE	dbo.Object
				SET		dbo.Object.Status = dbo.Object.Status | 0x08000000
				FROM	dbo.ViewHierarchy V1 (NOLOCK)
				WHERE	dbo.Object.ObjID = V1.ObjID
				AND		V1.ViewID = @t_viewid
				AND		dbo.Object.Status & 0x08000000 = 0
				AND		dbo.Object.ObjID NOT IN (SELECT DISTINCT ObjID FROM dbo.ViewHierarchy (NOLOCK) WHERE ViewID<>@t_viewid AND Status&0x08000000=0)
				IF (@@ERROR <> 0)
				BEGIN
					RAISERROR('DeleteObject: failed to remove the root obj of view %d',18,-1,@t_viewid)
					GOTO ERROR_EXIT
				END

				DELETE	dbo.SRoleView 
				WHERE	ViewID = @t_viewid
				IF (@@ERROR <> 0)
				BEGIN
					RAISERROR('DeleteObject: failed to remove SRoleView with ViewID %d.',18,-1,@t_viewid)
					GOTO ERROR_EXIT
				END

				DELETE	dbo.SRoleRight 
				WHERE	ViewID = @t_viewid
				IF (@@ERROR <> 0)
				BEGIN
					RAISERROR('DeleteObject: failed to remove SRoleRight with ViewID %d.',18,-1,@t_viewid)
					GOTO ERROR_EXIT
				END

				DELETE	dbo.ViewServerObject 
				WHERE	ViewID = @t_viewid
				IF (@@ERROR <> 0)
				BEGIN
					RAISERROR('DeleteObject: failed to remove ViewServerObject with ViewID %d.',18,-1,@t_viewid)
					GOTO ERROR_EXIT
				END

				DELETE	dbo.ViewHierarchy 
				WHERE	ViewID = @t_viewid
				IF (@@ERROR <> 0)
				BEGIN
					RAISERROR('DeleteObject: failed to remove ViewHierarchy with ViewID %d.',18,-1,@t_viewid)
					GOTO ERROR_EXIT
				END

				

				DELETE dbo.Views WHERE ViewID = @t_viewid
				IF (@@ERROR <> 0)
				BEGIN
					RAISERROR('DeleteObject: failed to remove Views with ViewID %d.',18,-1,@t_viewid)
					GOTO ERROR_EXIT
				END
			END

			DELETE #tmpview WHERE viewid=@t_viewid
			GOTO NEXTVIEW
		END
	END

	
	IF (@msremain&1 = 1)
	BEGIN
		SELECT @level = COUNT(objid) FROM #machUndelete WHERE status=3
		SELECT @tmp = 1
		WHILE (@tmp <= @level)
		BEGIN
			SET ROWCOUNT @tmp
			SELECT @status = objid FROM #machUndelete WHERE status=3
			SET ROWCOUNT 0
			IF (@tmp = 1)
				SELECT @mslist = Name FROM dbo.Object (NOLOCK) WHERE ObjID=@status
			ELSE
				SELECT @mslist = @mslist + ',' + Name FROM dbo.Object (NOLOCK) WHERE ObjID=@status

			SELECT @tmp = @tmp+1
		END
	END

	
	
	
	
	DECLARE @masterviewid int
	SELECT @masterviewid = ViewID FROM dbo.Views where Name = 'Master'
	IF (@masterviewid = @viewid) 
	BEGIN
		DELETE dbo.MSDesignation
		WHERE MachineObjID IN (SELECT objid FROM #objDelete)
		AND MachineObjID NOT IN (SELECT objid FROM #machUndelete)
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('DeleteObject: failed to delete MSDesignation, objid %d, viewid %d',18,-1,@objid,@viewid)
			GOTO ERROR_EXIT
		END
	END
	
	DECLARE @msid INT
	SELECT	@msid = MSID 
	FROM	dbo.MSStatus 
	WHERE	MachineObjID IN (SELECT objid FROM #objDelete)
	AND		MachineObjID NOT IN (SELECT objid FROM #machUndelete)
	
	SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
	IF (@myerror <> 0)
	BEGIN
		RAISERROR('DeleteObject: failed to select MSStatus',18,-1)
		GOTO ERROR_EXIT
	END

	IF (@myrowcount = 0)
	BEGIN
		UPDATE	dbo.MSDesignation
		SET		PrimaryMSID = NULL, 
				SecondaryMSID = NULL
		WHERE	PrimaryMSID = @msid
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('DeleteObject: failed to Update for PrimaryMSID = NULL for objid %d, viewid %d',18,-1,@objid,@viewid)
			GOTO ERROR_EXIT
		END
		UPDATE	dbo.MSDesignation
		SET		SecondaryMSID = NULL
		WHERE	SecondaryMSID = @msid
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('DeleteObject: failed to Update for SecondaryMSID = NULL for objid %d, viewid %d',18,-1,@objid,@viewid)
			GOTO ERROR_EXIT
		END

		DELETE	dbo.MSStatus
		WHERE	MachineObjID IN (SELECT objid FROM #objDelete)
		AND		MachineObjID NOT IN (SELECT objid FROM #machUndelete)
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('DeleteObject: failed to delete MSStatus for objid %d, viewid %d',18,-1,@objid,@viewid)
			GOTO ERROR_EXIT
		END
	END

	

	COMMIT TRANSACTION 
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0

ERROR_EXIT:
	IF (@@TRANCOUNT > 0 )
		ROLLBACK TRANSACTION 
	exec master..nqp_sp_error @pidx
	RETURN @retValue
END


GO


