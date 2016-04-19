IF OBJECT_ID ( 'dbo.AddSrvObjToView', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[AddSrvObjToView]
GO


CREATE PROCEDURE [dbo].[AddSrvObjToView]
	@toviewid int,
	@torootobj int,
	@fromviewid int,
	@srvname varchar(128),
	@fromparentgrpid int,
	@srvobjid int, --ENG219229
	@objonly int = 0
WITH ENCRYPTION
AS
-- @objonly=0: add server hierarchy
-- @objonly=1: add object only
SET NOCOUNT ON
DECLARE @now int, @mt int, @objid int, @iconid int, @level int,
        @typeid int, @vtypeid int, @machobj int, @objname varchar (128)
DECLARE @stime int, @pidx int

DECLARE @nrow1 int, @nrow2 int

exec master..nqp_sp_try 'AddSrvObjToView', @pidx output, @stime output

BEGIN TRANSACTION AddSrvObjToView
SAVE TRANSACTION AddSrvObjToView

EXEC master..nq_now @now output
EXEC master..nq_time @mt output

DECLARE @w_typeid int
SELECT @w_typeid = TypeID 
 FROM dbo.ObjectType 
  WHERE Name = 'NT_GenericFolder'
IF (@@ROWCOUNT <> 1 OR @@ERROR <> 0) 
BEGIN
	ROLLBACK TRANSACTION AddSrvObjToView
	COMMIT TRANSACTION AddSrvObjToView
	exec master..nqp_sp_error @pidx
	RAISERROR ('AddSrvObjToView: There is zero or multiple entries in ObjectType table for NT_GenericFolder', 18,-1)
	RETURN -1
END

--ENG219229
IF (@srvobjid = -1)
BEGIN
--select 	@fromviewid 'fromviewid',@srvname 'srvname',
--	@w_typeid 'w_typeid',@fromparentgrpid 'fromparentgrpid',@toviewid 'toviewid'
	IF EXISTS (SELECT 1 FROM dbo.Views WHERE ViewID=@toviewid AND Name like '<%>')
	BEGIN
		SELECT @objid=O.ObjID, @iconid=V.IconID 
		  FROM dbo.Object O, dbo.ViewHierarchy V
		  WHERE V.ViewID = @fromviewid 
		   AND O.ObjID = V.ObjID 
		   AND O.Name = @srvname
		   AND O.TypeID <> @w_typeid
		   -- ENG211220 - Cannot add object resources when creating Snapshot from Master folder.
		     --AND V.ParentObjID = @fromparentgrpid
		       -- ENG189783 - could not add server under server group in
		       -- master view to rule based view
		   AND O.Status&0x08000000 = 0
		   AND V.Status&0x08000000 = 0
		IF (@@ROWCOUNT <> 1 OR @@ERROR <> 0) 
		BEGIN
		  ROLLBACK TRANSACTION AddSrvObjToView
		  COMMIT TRANSACTION AddSrvObjToView
		  exec master..nqp_sp_error @pidx
		  RAISERROR ('AddSrvObjToView: server object %s does not exist in view %d',
			     18,-1,@srvname,@fromviewid)
		  RETURN -1
		END
	END
	ELSE
	BEGIN
		SELECT @objid=O.ObjID, @iconid=V.IconID 
		  FROM dbo.Object O, dbo.ViewHierarchy V
		  WHERE V.ViewID = @fromviewid 
		   AND O.ObjID = V.ObjID 
		   AND O.Name = @srvname
		   AND O.TypeID <> @w_typeid
		   -- ENG211220 - Cannot add object resources when creating Snapshot from Master folder.
		     AND V.ParentObjID = @fromparentgrpid
		       -- ENG189783 - could not add server under server group in
		       --             master view to rule based view
		   AND O.Status&0x08000000 = 0
		   AND V.Status&0x08000000 = 0
		IF (@@ROWCOUNT <> 1 OR @@ERROR <> 0) 
		BEGIN
		  ROLLBACK TRANSACTION AddSrvObjToView
		  COMMIT TRANSACTION AddSrvObjToView
		  exec master..nqp_sp_error @pidx
		  RAISERROR ('AddSrvObjToView: server object %s does not exist in view %d',
			     18,-1,@srvname,@fromviewid)
		  RETURN -1
		END
	END
END
ELSE
BEGIN
	IF EXISTS (SELECT 1 FROM dbo.Views WHERE ViewID=@toviewid AND Name like '<%>')
	BEGIN
		SELECT @objid=O.ObjID, @iconid=V.IconID 
	  	FROM dbo.Object O, dbo.ViewHierarchy V
	  	WHERE V.ViewID = @fromviewid 
	   	AND O.ObjID = V.ObjID 
	   	AND O.Name = @srvname
	   	AND O.ObjID = @srvobjid
	   	AND O.TypeID <> @w_typeid
	   	-- ENG211220 - Cannot add object resources when creating Snapshot from Master folder.
	     	--AND V.ParentObjID = @fromparentgrpid
	       	-- ENG189783 - could not add server under server group in
	       	--             master view to rule based view
	   	AND O.Status&0x08000000 = 0
	   	AND V.Status&0x08000000 = 0
		IF (@@ERROR <> 0) 
		BEGIN
	  		ROLLBACK TRANSACTION AddSrvObjToView
	  		COMMIT TRANSACTION AddSrvObjToView
	  		exec master..nqp_sp_error @pidx
	  		RAISERROR ('AddSrvObjToView: server object %s does not exist in view %d',
		     	18,-1,@srvname,@fromviewid)
	  		RETURN -1
		END
	END
	ELSE
	BEGIN
		SELECT @objid=O.ObjID, @iconid=V.IconID 
	  	FROM dbo.Object O, dbo.ViewHierarchy V
	  	WHERE V.ViewID = @fromviewid 
	   	AND O.ObjID = V.ObjID 
	   	AND O.Name = @srvname
	   	AND O.ObjID = @srvobjid
	   	AND O.TypeID <> @w_typeid
	   	-- ENG211220 - Cannot add object resources when creating Snapshot from Master folder.
	     	AND V.ParentObjID = @fromparentgrpid
	       	-- ENG189783 - could not add server under server group in
	       	--             master view to rule based view
	   	AND O.Status&0x08000000 = 0
	   	AND V.Status&0x08000000 = 0
		IF (@@ERROR <> 0) 
		BEGIN
	  		ROLLBACK TRANSACTION AddSrvObjToView
	  		COMMIT TRANSACTION AddSrvObjToView
	  		exec master..nqp_sp_error @pidx
	  		RAISERROR ('AddSrvObjToView: server object %s does not exist in view %d',
		     	18,-1,@srvname,@fromviewid)
	  		RETURN -1
		END

	END
END

CREATE TABLE #T_AddSrvObjToView (objid int, lev int, iconid int null)
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION AddSrvObjToView
	COMMIT TRANSACTION AddSrvObjToView
	exec master..nqp_sp_error @pidx
	RAISERROR('AddSrvObjToView: failed to create table #T_AddSrvObjToView',18,-1)
	RETURN -1
END

/* insert server object into the new view */
IF EXISTS (SELECT ObjID FROM dbo.ViewHierarchy WHERE ObjID = @objid  
             AND ViewID = @toviewid AND Status & 0x08000000 = 0x08000000)
BEGIN
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION AddSrvObjToView
		COMMIT TRANSACTION AddSrvObjToView
		exec master..nqp_sp_error @pidx
		RAISERROR('AddSrvObjToView: failed in IF EXISTS (SELECT ObjID FROM dbo.ViewHierarchy...',18,-1)
		RETURN -1
	END

	--
	-- recursively delete mark-deleted records rooted at @objid in @toviewid from VH
	--
	DECLARE @t_objid int

	CREATE TABLE #S_AddSrvObjToView (objid int)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION AddSrvObjToView
		COMMIT TRANSACTION AddSrvObjToView
		exec master..nqp_sp_error @pidx
		RAISERROR('AddSrvObjToView: failed to create table #S_AddSrvObjToView',18,-1)
		RETURN -1
	END

	INSERT INTO #T_AddSrvObjToView (objid, lev) VALUES (@objid,1)
	SELECT @level = 1
	WHILE @level > 0
	BEGIN
	  IF EXISTS (SELECT * FROM #T_AddSrvObjToView WHERE lev = @level)
	  BEGIN
		SELECT @t_objid = objid FROM #T_AddSrvObjToView WHERE lev = @level
		INSERT #S_AddSrvObjToView (objid) SELECT objid FROM #T_AddSrvObjToView WHERE lev = @level AND objid = @t_objid
		DELETE #T_AddSrvObjToView WHERE lev = @level AND objid = @t_objid
		INSERT #T_AddSrvObjToView (objid, lev)
		  SELECT ObjID, @level+1
		  FROM dbo.ViewHierarchy
		  WHERE ParentObjID = @t_objid AND ViewID = @toviewid AND Status&0x08000000=0x08000000
		IF (@@ROWCOUNT > 0)
		  SELECT @level = @level + 1
	  END
	  ELSE
		SELECT @level = @level - 1
	END

	DELETE dbo.ViewHierarchy
		FROM #S_AddSrvObjToView
		WHERE #S_AddSrvObjToView.objid = dbo.ViewHierarchy.ObjID
		AND dbo.ViewHierarchy.ViewID=@toviewid	-- no need to filter on dbo.ViewHierarchy.Status
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION AddSrvObjToView
		COMMIT TRANSACTION AddSrvObjToView
		exec master..nqp_sp_error @pidx
		RAISERROR('AddSrvObjToView: failed to delete mark-deleted records in ViewHierarchy, objid %d, viewid %d',18,-1,@objid,@toviewid)
		RETURN -1
	END
END
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION AddSrvObjToView
	COMMIT TRANSACTION AddSrvObjToView
	exec master..nqp_sp_error @pidx
	RAISERROR('AddSrvObjToView: failed in IF EXISTS (SELECT ObjID FROM dbo.ViewHierarchy...',18,-1)
	RETURN -1
END

BEGIN
-- SAM: just to make sure that the ViewHierarchy is not corrupt
-- don't really care whether it is marked for deletion or not
	DELETE dbo.ViewHierarchy
	 WHERE ViewID = @toviewid and ObjID = @objid
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION AddSrvObjToView
		COMMIT TRANSACTION AddSrvObjToView
		exec master..nqp_sp_error @pidx
		RAISERROR('AddSrvObjToView: failed to delete existing server object %s in view %d',18,-1,@srvname,@toviewid)
		RETURN -1
	END

  INSERT dbo.ViewHierarchy(ViewID, ObjID, ParentObjID, IconID, ModificationTime)
    VALUES(@toviewid,@objid,@torootobj,@iconid,@mt)
  IF (@@ERROR <> 0)
  BEGIN
    ROLLBACK TRANSACTION AddSrvObjToView
    COMMIT TRANSACTION AddSrvObjToView
	exec master..nqp_sp_error @pidx
    RAISERROR('AddSrvObjToView: failed to create server object %s in view %d',
	     18,-1,@srvname,@toviewid)
    RETURN -1
  END

/* CRS# 18747 Need to add Root Object into ViewServerObject 
   when directly discovering from Custom View 
   -sam
*/
	DECLARE @w_machineobjid int, @w_serverobjid int
	SELECT @w_machineobjid = RootMachineObjID, @w_serverobjid = RootSrvObjID FROM dbo.Object WHERE ObjID = @objid
	IF (@@ERROR <> 0) 
	BEGIN
		ROLLBACK TRANSACTION AddSrvObjToView
		COMMIT TRANSACTION AddSrvObjToView
		exec master..nqp_sp_error @pidx
		RAISERROR ('AddSrvObjToView: failed in select Object table', 18,-1)
		RETURN -1
	END
	IF ((@objid = @w_machineobjid ) OR (@objid = @w_serverobjid)) --AND ((@w_machineobjid IS NOT NULL) AND (@w_serverobjid IS NOT NULL))
	BEGIN
		IF EXISTS (SELECT * FROM dbo.ViewServerObject WHERE ViewID = @toviewid AND SrvObjID = @objid AND MachObjID = @w_machineobjid)
		BEGIN
			IF (@@ERROR<>0)
			BEGIN
				ROLLBACK TRANSACTION AddSrvObjToView
				COMMIT TRANSACTION AddSrvObjToView
				exec master..nqp_sp_error @pidx
				RAISERROR('AddSrvObjToView: failed in IF EXISTS (SELECT * FROM dbo.ViewServerObject WHERE ViewID...',
					18,-1)
				RETURN -1
			END
	/* will just delete existing one*/
			DELETE dbo.ViewServerObject WHERE ViewID = @toviewid AND SrvObjID = @objid AND MachObjID = @w_machineobjid
			IF (@@ERROR <> 0)
			BEGIN
				ROLLBACK TRANSACTION AddSrvObjToView
				COMMIT TRANSACTION AddSrvObjToView
				exec master..nqp_sp_error @pidx
				RAISERROR('AddSrvObjToView: failed DELETE dbo.ViewServerObject',18,-1)
				RETURN -1
			END
		END
		IF (@@ERROR<>0)
		BEGIN
			ROLLBACK TRANSACTION AddSrvObjToView
			COMMIT TRANSACTION AddSrvObjToView
			exec master..nqp_sp_error @pidx
			RAISERROR('AddSrvObjToView: failed in IF EXISTS (SELECT * FROM dbo.ViewServerObject WHERE ViewID...',
				18,-1)
			RETURN -1
		END
		INSERT dbo.ViewServerObject (ViewID,SrvObjID,MachObjID,IconID,ModificationTime)
		 VALUES(@toviewid, @objid, @w_machineobjid, @iconid, @mt)
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION AddSrvObjToView
			COMMIT TRANSACTION AddSrvObjToView
			exec master..nqp_sp_error @pidx
			RAISERROR('AddSrvObjToView: failed insert into ViewServerObject',18,-1,@srvname,@toviewid)
			RETURN -1
		END
	END
END

/* Recursive insert */
SET NOCOUNT ON

TRUNCATE TABLE #T_AddSrvObjToView
INSERT INTO #T_AddSrvObjToView (objid, lev, iconid) VALUES (@objid,1,@iconid)
SELECT @level = 1
WHILE (@level > 0)
BEGIN 
  IF EXISTS (SELECT * FROM #T_AddSrvObjToView WHERE lev = @level) 
  BEGIN 
    SELECT TOP 1 @objid=objid FROM #T_AddSrvObjToView WHERE lev = @level
    DELETE FROM #T_AddSrvObjToView WHERE lev = @level AND objid = @objid

    INSERT #T_AddSrvObjToView (objid, lev, iconid)
      SELECT ObjID, @level+1, IconID
      FROM dbo.ViewHierarchy
      WHERE ViewID = @fromviewid AND 
	    ParentObjID = @objid AND
        Status & 0x08000000 = 0
--	    AND ObjID NOT IN (SELECT ObjID FROM dbo.ViewHierarchy WHERE ViewID = @toviewid AND Status & 0x08000000 = 0)

-- ENG192232: The server object has no child.
    select @nrow1 = @@ROWCOUNT 
    select @nrow2 = 0
    IF (@nrow1 = 0)
    BEGIN
	IF EXISTS( SELECT * FROM dbo.Object WHERE RootSrvObjID = @objid)
	BEGIN
		IF NOT EXISTS(SELECT * From dbo.ViewServerObject Where ViewID = @toviewid And SrvObjID = @objid )
		Begin
			INSERT dbo.ViewServerObject (ViewID,SrvObjID,MachObjID,IconID,ModificationTime)
				VALUES(@toviewid, @objid,@machobj, @iconid, @mt)
			IF (@@ERROR <> 0)
			BEGIN
				ROLLBACK TRANSACTION AddSrvObjToView
				COMMIT TRANSACTION AddSrvObjToView
				exec master..nqp_sp_error @pidx
				RAISERROR('AddSrvObjToView: failed to insert ViewServerObject for server %d into view %d',18,-1,@machobj,@toviewid)
				RETURN -1
			END 
--		SELECT @level = @level -1
		End
	END
--	SELECT @level = @level -1
    END
    ELSE
    IF (@nrow1 > 0)
    BEGIN 
		SELECT @level = @level + 1
		IF (@objonly=0)
		BEGIN

-- SAM: just to make sure that the ViewHierarchy is not corrupt
-- don't really care whether it is marked for deletion or not
			DELETE dbo.ViewHierarchy
			 FROM dbo.ViewHierarchy A, #T_AddSrvObjToView B
			  WHERE A.ViewID = @toviewid 
			  AND A.ObjID = B.objid
			  AND B.lev = @level
			IF (@@ERROR <> 0)
			BEGIN
				ROLLBACK TRANSACTION AddSrvObjToView
				COMMIT TRANSACTION AddSrvObjToView
				exec master..nqp_sp_error @pidx
				RAISERROR('AddSrvObjToView: failed to delete exiting sub-objects for server %s into view %d',18,-1,@srvname,@toviewid)
				RETURN -1
			END    

			INSERT dbo.ViewHierarchy(ViewID, ObjID, ParentObjID, IconID, ModificationTime)	-- no need to check existence
				SELECT @toviewid, objid, @objid, iconid, @mt
				  FROM #T_AddSrvObjToView
				  WHERE lev = @level

			IF (@@ERROR <> 0)
			BEGIN
				ROLLBACK TRANSACTION AddSrvObjToView
				COMMIT TRANSACTION AddSrvObjToView
				exec master..nqp_sp_error @pidx
				RAISERROR('AddSrvObjToView: failed to insert sub-objects for server %s into view %d',18,-1,@srvname,@toviewid)
				RETURN -1
			END    
		END

		SELECT @iconid = T.IconID,
		         @typeid = T.TypeID,
				 @vtypeid = T.VTypeID,
				 @objname = T.Name,
				 @machobj=RootMachineObjID
			FROM dbo.ObjectType T, dbo.Object O
			WHERE O.ObjID = @objid
			AND O.TypeID = T.TypeID
            AND O.Status & 0x08000000 = 0
			IF (@@ROWCOUNT <> 1 OR @@ERROR <> 0) 
		BEGIN
			ROLLBACK TRANSACTION AddSrvObjToView
			COMMIT TRANSACTION AddSrvObjToView
			exec master..nqp_sp_error @pidx
			RAISERROR('AddSrvObjToView: no objid %d found in Object table',18,-1,@objid)
			RETURN -1
		END

		/* START CRS#9027 kng-0600 */
		/* Assume the rows with the same ObjID in ViewHierarchy have the same iconID. */
		/* To optimize, @iconid can be removed from the above SELECT statement */
		SELECT @iconid=H.IconID FROM dbo.ViewHierarchy H WHERE H.ObjID = @objid AND H.Status & 0x08000000 = 0
			IF (@@ERROR <> 0)  --  cannot check @@ROWCOUNT <> 1 because it will return multiple rows with the same iconid
			BEGIN
				ROLLBACK TRANSACTION AddSrvObjToView
				COMMIT TRANSACTION AddSrvObjToView
				exec master..nqp_sp_error @pidx
				RAISERROR('AddSrvObjToView: failed select iconid from ViewHierarchy objid : %d',18,-1,@objid)
				RETURN -1
			END
		/* END CRS#9027 */

		DECLARE @flag int, @t_machobjid int

		SELECT @flag = CASE
				WHEN @typeid IN (SELECT TypeID From dbo.fnListAllMachineType(0)) THEN 1--  tt ENG172733 
					--(@typeid=2 or @typeid=16) THEN 1		-- NT_MachineFolder or UNIX_MachineFolder
				WHEN (@typeid = 1 AND @iconid <> 12) THEN 2	-- GENERIC_FOLDER i.e. for Server group
				WHEN (@vtypeid = 1001 AND @objname <> 'NT_CPUFolder' AND @objname <> 'UNIX_CPUFolder') THEN 3	-- server obj
				ELSE 0
				END
		IF (@flag <> 0)
		BEGIN
			SELECT @t_machobjid = CASE @flag
						WHEN 1 THEN @objid	-- NT_MachineFolder or UNIX_MachineFolder
						WHEN 2 THEN NULL	-- GENERIC_FOLDER, i.e., server group
						ELSE @machobj		-- server obj
						END
			IF EXISTS (SELECT SrvObjID FROM dbo.ViewServerObject WHERE ViewID=@toviewid AND SrvObjID=@objid)	-- no need to filter on Status
			BEGIN
				IF (@@ERROR<>0)
				BEGIN
					ROLLBACK TRANSACTION AddSrvObjToView
					COMMIT TRANSACTION AddSrvObjToView
					exec master..nqp_sp_error @pidx
					RAISERROR('AddSrvObjToView: SELECT SrvObjID FROM dbo.ViewServerObject, objid %d, viewid %d',18,-1,@objid,@toviewid)
					RETURN -1
				END
				UPDATE dbo.ViewServerObject
				  SET MachObjID = @t_machobjid,
					IconID = @iconid,
					ModificationTime = @mt,
					Status = Status & 0xF7FFFFFF
				  WHERE ViewID=@toviewid AND SrvObjID=@objid
				IF (@@ERROR <> 0)
				BEGIN
					ROLLBACK TRANSACTION AddSrvObjToView
					COMMIT TRANSACTION AddSrvObjToView
					exec master..nqp_sp_error @pidx
					RAISERROR('AddSrvObjToView: UPDATE dbo.ViewServerObject failed, objid %d, viewid %d',18,-1,@objid,@toviewid)
					RETURN -1
				END
			END
			ELSE
			BEGIN
				IF (@@ERROR<>0)
				BEGIN
					ROLLBACK TRANSACTION AddSrvObjToView
					COMMIT TRANSACTION AddSrvObjToView
					exec master..nqp_sp_error @pidx
					RAISERROR('AddSrvObjToView: SELECT SrvObjID FROM dbo.ViewServerObject, objid %d, viewid %d',18,-1,@objid,@toviewid)
					RETURN -1
				END
				INSERT dbo.ViewServerObject (ViewID,SrvObjID,MachObjID,IconID,ModificationTime)
					VALUES(@toviewid, @objid, @t_machobjid, @iconid, @mt)
				IF (@@ERROR<>0)
				BEGIN
					ROLLBACK TRANSACTION AddSrvObjToView
					COMMIT TRANSACTION AddSrvObjToView
					exec master..nqp_sp_error @pidx
					RAISERROR('AddSrvObjToView: INSERT dbo.ViewServerObject failed, objid %d, viewid %d',18,-1,@objid,@toviewid)
					RETURN -1
				END
			END
		END
	END 
  END 
  ELSE
      SELECT @level = @level - 1

  IF (@objonly=1) GOTO DONE
END
-- to reset the object modtime for UI polling
-- probably the @objid is a machine but just to make sure...
SELECT @machobj=RootMachineObjID 
 FROM dbo.Object
  WHERE ObjID = @objid
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION AddSrvObjToView
	COMMIT TRANSACTION AddSrvObjToView
	exec master..nqp_sp_error @pidx
	RAISERROR('AddSrvObjToView: failed to retrieve @machobj for objid %d, viewid %d',18,-1,@objid,@toviewid)
	RETURN -1
END
UPDATE dbo.Object
 SET ModificationTime = @mt
  WHERE RootMachineObjID = @machobj
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION AddSrvObjToView
	COMMIT TRANSACTION AddSrvObjToView
	exec master..nqp_sp_error @pidx
	RAISERROR('AddSrvObjToView: failed to update modtime for objid %d, viewid %d',18,-1,@objid,@toviewid)
	RETURN -1
END
DONE:
COMMIT TRANSACTION AddSrvObjToView
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


