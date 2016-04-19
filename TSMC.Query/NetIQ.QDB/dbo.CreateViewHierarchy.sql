IF OBJECT_ID ( 'dbo.CreateViewHierarchy', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateViewHierarchy]
GO


CREATE PROCEDURE [dbo].[CreateViewHierarchy]
	@viewid int,
	@objid int,
	@parentobjid int,
	@iconid int
WITH ENCRYPTION
AS

DECLARE @mt int, @typeid int, @vtypeid int, @machobj int, @objname varchar(128), @_parentobjid int, @_status int
DECLARE @stime int, @pidx int, @tmpiconid int
EXEC master..nq_time @mt output
exec master..nqp_sp_try 'CreateViewHierarchy', @pidx output, @stime output

BEGIN TRANSACTION CreateViewHierarchy
SAVE TRANSACTION CreateViewHierarchy


IF (@iconid IS NULL)
BEGIN
  SELECT @iconid=IconID 
    FROM dbo.ViewHierarchy (NOLOCK)
   WHERE ObjID=@objid AND Status & 0x08000000 <> 0x08000000

END
ELSE
BEGIN

  SELECT @tmpiconid = NULL
  SELECT @tmpiconid=IconID 
   FROM dbo.ViewHierarchy (NOLOCK)
    WHERE ObjID=@objid 
	 AND Status & 0x08000000 <> 0x08000000
  IF (@tmpiconid IS NOT NULL)
  BEGIN
    IF (@tmpiconid <> @iconid)
    BEGIN 
      UPDATE dbo.ViewHierarchy
        SET IconID=@iconid, ModificationTime=@mt
        WHERE ObjID=@objid AND Status & 0x08000000 <> 0x08000000
      IF (@@ERROR <> 0)
	  BEGIN
				ROLLBACK TRANSACTION CreateViewHierarchy
				COMMIT TRANSACTION CreateViewHierarchy
				RAISERROR('CreateViewHierarchy: failed to update ViewHierarchy (%d %d)',18,-1,@iconid,@objid)
				exec master..nqp_sp_error @pidx
				RETURN -1
	  END
    END
  END
END


IF (@iconid IS NULL)
BEGIN
  SELECT @iconid = T.IconID,
         @typeid = T.TypeID,
		 @vtypeid = T.VTypeID,
		 @objname = T.Name,
		 @machobj = O.RootMachineObjID
	FROM dbo.ObjectType T (NOLOCK), dbo.Object O (NOLOCK)
	WHERE O.ObjID = @objid 
	 AND O.TypeID = T.TypeID
     AND O.Status & 0x08000000 <> 0x08000000
  IF (@@ROWCOUNT <> 1 OR @@ERROR <> 0) 
  BEGIN
    ROLLBACK TRANSACTION CreateViewHierarchy
    COMMIT TRANSACTION CreateViewHierarchy
    exec master..nqp_sp_error @pidx
	RAISERROR('CreateViewHierarchy: no objid %d found in Object table',	18,-1,@objid)
	RETURN -1
  END
END
ELSE
BEGIN
  SELECT @typeid = T.TypeID,
	 @vtypeid = T.VTypeID,
	 @objname = T.Name,
	 @machobj = O.RootMachineObjID
   FROM dbo.ObjectType T (NOLOCK), dbo.Object O (NOLOCK)
    WHERE O.ObjID = @objid 
	 AND O.TypeID = T.TypeID
     AND O.Status & 0x08000000 <> 0x08000000
  IF (@@ROWCOUNT <> 1 OR @@ERROR <> 0) 
  BEGIN
    ROLLBACK TRANSACTION CreateViewHierarchy
    COMMIT TRANSACTION CreateViewHierarchy
    exec master..nqp_sp_error @pidx
    RAISERROR('CreateViewHierarchy: no objid %d found in Object table',18,-1,@objid)
    RETURN -1
  END
END










SELECT @_parentobjid = ParentObjID, @_status = Status
	FROM dbo.ViewHierarchy (NOLOCK)
    WHERE ViewID = @viewid
	AND ObjID = @objid

IF (@@ROWCOUNT=1 AND @_parentobjid = @parentobjid)
BEGIN
  
  UPDATE dbo.ViewHierarchy
   SET Status  = Status & 0xF7FFFFFF,
	IconID = @iconid,
	ModificationTime = @mt
   WHERE ViewID = @viewid
    AND ObjID = @objid
    AND ParentObjID = @parentobjid	
  IF (@@ERROR <> 0)
  BEGIN
    ROLLBACK TRANSACTION CreateViewHierarchy
    COMMIT TRANSACTION CreateViewHierarchy
    exec master..nqp_sp_error @pidx
    RAISERROR('CreateViewHierarchy: failed to update dbo.ViewHierarchy (%d %d %d %d)',18,-1,@viewid, @objid, @parentobjid, @iconid)
    RETURN -1
  END
END
ELSE
BEGIN
	
	IF (@_status IS NOT NULL AND @parentobjid <> @_parentobjid)
	BEGIN
		IF (@_status&0x08000000=0)
		BEGIN
			ROLLBACK TRANSACTION CreateViewHierarchy
			COMMIT TRANSACTION CreateViewHierarchy
			exec master..nqp_sp_error @pidx
			
			
			RAISERROR('CreateViewHierarchy: try to insert objid %d/parentobjid %d but objid %d/parentobjid %d already exists in view %d',18,-1,@objid,@parentobjid,@objid,@_parentobjid,@viewid)
			RETURN -1
		END
		ELSE
		BEGIN
			
			
			DELETE dbo.ViewHierarchy WHERE ViewID=@viewid AND ObjID=@objid
			IF (@@ERROR<>0)
			BEGIN
				ROLLBACK TRANSACTION CreateViewHierarchy
				COMMIT TRANSACTION CreateViewHierarchy
				exec master..nqp_sp_error @pidx
				RAISERROR('CreateViewHierarchy: failed to remove objid %d in view %d',18,-1,@objid,@viewid)
				RETURN -1
			END
		END
	END

	
	INSERT dbo.ViewHierarchy (ViewID, ObjID, ParentObjID, IconID, ModificationTime)
	  VALUES (@viewid, @objid, @parentobjid, @iconid, @mt)
	IF (@@ERROR <> 0) 
	BEGIN
	  ROLLBACK TRANSACTION CreateViewHierarchy
	  COMMIT TRANSACTION CreateViewHierarchy
	  exec master..nqp_sp_error @pidx
	  RAISERROR('CreateViewHierarchy: ViewHierarchy insertion failed (%d %d %d %d)',18,-1,@viewid, @objid, @parentobjid, @iconid)
	  RETURN -1
	END
END


IF EXISTS(SELECT * from  dbo.fnListAllMachineType(0) Where TypeID = @typeid)
BEGIN
	IF EXISTS (SELECT * FROM dbo.ViewServerObject (NOLOCK)
				WHERE ViewID = @viewid
				 AND SrvObjID = @objid


				 AND Status & 0x08000000 = 0x08000000)
	BEGIN
	  UPDATE dbo.ViewServerObject
		SET Status  = Status & 0xF7FFFFFF,
			MachObjID = @objid,
			IconID = @iconid,
			ModificationTime = @mt
	   WHERE ViewID = @viewid
		AND SrvObjID = @objid


		AND Status & 0x08000000 = 0x08000000
	  IF (@@ERROR <> 0)
	  BEGIN
		ROLLBACK TRANSACTION CreateViewHierarchy
		COMMIT TRANSACTION CreateViewHierarchy
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateViewHierarchy: failed to update (MachineObject) dbo.ViewServerObject (%d %d %d %d)',18,-1,@viewid, @objid, @objid, @iconid)
		RETURN -1
	  END
   END
   ELSE
   BEGIN
	  INSERT dbo.ViewServerObject (ViewID,SrvObjID,MachObjID,IconID,ModificationTime)
		VALUES(@viewid, @objid, @objid, @iconid, @mt) 
	  IF (@@ERROR <> 0)
	  BEGIN
		ROLLBACK TRANSACTION CreateViewHierarchy
		COMMIT TRANSACTION CreateViewHierarchy
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateViewHierarchy: ViewServerObject insertion (MachineObject) failed (%d %d %d %d)',18,-1,@viewid, @objid, @objid, @iconid)
		RETURN -1
	  END
   END


  IF NOT EXISTS (SELECT * FROM dbo.PortalJobSummary (NOLOCK) WHERE RootSrvObjID = @objid)
  BEGIN
    INSERT dbo.PortalJobSummary(RootSrvObjID, MachineObjID)
      VALUES(@objid, @objid)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION CreateViewHierarchy
		COMMIT TRANSACTION CreateViewHierarchy
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateViewHierarchy: failed to insert PortalJobSummary, viewid %d, srvobjid %d, machobj %d',18,-1,@viewid, @objid, @objid)
		RETURN -1
	END
  END
END
ELSE
IF (@typeid = 1 AND @iconid <> 12) 
BEGIN
	IF EXISTS (SELECT * FROM dbo.ViewServerObject (NOLOCK)
				WHERE ViewID = @viewid
				 AND SrvObjID = @objid


				 AND Status & 0x08000000 = 0x08000000)
	BEGIN
	  UPDATE dbo.ViewServerObject
		SET Status  = Status & 0xF7FFFFFF,
			MachObjID = NULL,
			IconID = @iconid,
			ModificationTime = @mt
	   WHERE ViewID = @viewid
		AND SrvObjID = @objid


		AND Status & 0x08000000 = 0x08000000
	  IF (@@ERROR <> 0)
	  BEGIN
		ROLLBACK TRANSACTION CreateViewHierarchy
		COMMIT TRANSACTION CreateViewHierarchy
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateViewHierarchy: failed to update (ServerGroup) dbo.ViewServerObject (%d %d %d)',18,-1,@viewid, @objid, @iconid)
		RETURN -1
	  END
   END
   ELSE
   BEGIN
	  INSERT dbo.ViewServerObject (ViewID,SrvObjID,MachObjID,IconID,ModificationTime)
		VALUES(@viewid, @objid, NULL, @iconid, @mt) 
	  IF (@@ERROR <> 0)
	  BEGIN
		ROLLBACK TRANSACTION CreateViewHierarchy
		COMMIT TRANSACTION CreateViewHierarchy
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateViewHierarchy: ViewServerObject insertion (ServerGroup) failed (%d %d NULL %d)',18,-1,@viewid, @objid, @iconid)
		RETURN -1
	  END
  END
END
ELSE
BEGIN

  IF (@vtypeid = 1001 AND (@objname <> 'NT_CPUFolder' AND @objname <> 'UNIX_CPUFolder'))
  BEGIN
	IF EXISTS (SELECT * FROM dbo.ViewServerObject (NOLOCK)
				WHERE ViewID = @viewid
				 AND SrvObjID = @objid


				 AND Status & 0x08000000 = 0x08000000)
	BEGIN
	  UPDATE dbo.ViewServerObject
		SET Status  = Status & 0xF7FFFFFF,
			MachObjID = @machobj,
			IconID = @iconid,
			ModificationTime = @mt
	   WHERE ViewID = @viewid
		AND SrvObjID = @objid


		AND Status & 0x08000000 = 0x08000000
	  IF (@@ERROR <> 0)
	  BEGIN
		ROLLBACK TRANSACTION CreateViewHierarchy
		COMMIT TRANSACTION CreateViewHierarchy
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateViewHierarchy: failed to update (AppServer) dbo.ViewServerObject (%d %d %d %d)',18,-1,@viewid, @objid, @machobj, @iconid)
		RETURN -1
	  END
   END
   ELSE
   BEGIN
		INSERT dbo.ViewServerObject (ViewID,SrvObjID,MachObjID,IconID,ModificationTime)
		  VALUES(@viewid, @objid,@machobj,@iconid, @mt)
		IF (@@ERROR <> 0)
		BEGIN
		  ROLLBACK TRANSACTION CreateViewHierarchy
		  COMMIT TRANSACTION CreateViewHierarchy
		  exec master..nqp_sp_error @pidx
		  RAISERROR('CreateViewHierarchy: ViewServerObject insertion (AppServer) failed (%d %d %d %d)',18,-1,@viewid, @objid,@machobj,@iconid)
		  RETURN -1
		END
   END

  END
END 

COMMIT TRANSACTION CreateViewHierarchy
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


