IF OBJECT_ID ( 'dbo.UpdateDVAddSrvObjToView', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateDVAddSrvObjToView]
GO


CREATE PROCEDURE [dbo].[UpdateDVAddSrvObjToView] 
	@dynaViewID int,
	@dynaViewObjID int,
	@rootmachineobjid int,
	@rootsrvobjid int
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @ViewName varchar(255)
DECLARE @ViewType varchar(255)
DECLARE @ViewID int
DECLARE @parentObjID int
DECLARE @machinename varchar (128)
DECLARE @mt int
DECLARE @stime int, @pidx int, @rc int
exec master..nqp_sp_try 'UpdateDVAddSrvObjToView', @pidx output, @stime output

CREATE TABLE #vh (ObjID int NOT NULL, ParentObjID int NULL, IconID int NULL)

SELECT @ViewName=C.Name
 FROM dbo.Object A (NOLOCK), dbo.ObjectType B (NOLOCK), dbo.Component C (NOLOCK)
  WHERE A.RootMachineObjID = @rootmachineobjid
  AND A.RootSrvObjID = @rootsrvobjid
  AND A.Status&0x08000000 = 0
  AND A.TypeID = B.TypeID
  AND B.ComponentID = C.ComponentID 
  AND UPPER(C.Name) <> '_APPMANAGER_'
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RETURN -1
END
SELECT @ViewID = ViewID 
 FROM dbo.Views (NOLOCK)
  WHERE Name = @ViewName
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RETURN -1
END
SELECT @parentObjID = ParentObjID 
 FROM dbo.ViewHierarchy (NOLOCK)
  WHERE ViewID =@ViewID
  AND ObjID = @rootsrvobjid
  AND Status&0x08000000 = 0
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RETURN -1
END


SELECT @ViewType = ViewType 
 FROM dbo.Views
  WHERE ViewID = @dynaViewID
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RETURN -1
END
EXEC master..nq_time @mt output

IF (UPPER(@ViewType) = 'COMPUTER')
BEGIN

	IF NOT EXISTS (SELECT 1 
			FROM dbo.ViewHierarchy 
			 WHERE ViewID = @dynaViewID
			 AND ObjID = @rootmachineobjid
			 AND Status & 0x08000000 = 0
			)
	BEGIN
	
		DELETE dbo.ViewHierarchy
		 FROM dbo.ViewHierarchy A, dbo.Object B
		 WHERE A.ViewID = @dynaViewID
		 AND B.RootMachineObjID = @rootmachineobjid
		 AND A.ObjID = B.ObjID
		IF (@@ERROR<>0)
		BEGIN
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
	
		DELETE dbo.ViewServerObject
		 FROM dbo.ViewServerObject A 
		 WHERE A.ViewID = @dynaViewID
		 AND A.MachObjID = @rootmachineobjid


		IF (@@ERROR<>0)
		BEGIN
			exec master..nqp_sp_error @pidx
			RETURN -1
		END

		INSERT dbo.ViewHierarchy (ViewID, ObjID, ParentObjID, IconID, ModificationTime, Status)
		 SELECT @dynaViewID, @rootmachineobjid, @dynaViewObjID, IconID, @mt, 0
		  FROM dbo.Object A, dbo.ObjectType B
		   WHERE A.ObjID = @rootmachineobjid
		   AND A.TypeID = B.TypeID
		IF (@@ERROR<>0)
		BEGIN
			exec master..nqp_sp_error @pidx
			RETURN -1
		END


		INSERT dbo.ViewServerObject (ViewID, SrvObjID, MachObjID, IconID, ModificationTime, Status)
		 SELECT @dynaViewID, @rootmachineobjid, @rootmachineobjid, IconID, @mt, 0
		  FROM dbo.Object A, dbo.ObjectType B
		   WHERE A.ObjID = @rootmachineobjid
		   AND A.TypeID = B.TypeID
		IF (@@ERROR<>0)
		BEGIN
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
	END


	INSERT #vh (ObjID, ParentObjID, IconID)
	 SELECT A.ObjID, A.ParentObjID, IconID
	  FROM dbo.ViewHierarchy A (NOLOCK), dbo.Object B (NOLOCK)
	   WHERE ViewID = 0
	   AND A.Status & 0x0800000 = 0
	   AND B.Status & 0x0800000 = 0
	   AND A.ObjID = B.ObjID
	   AND B.RootMachineObjID = @rootmachineobjid
	   AND B.RootSrvObjID = @rootsrvobjid
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RETURN -1
	END

	DELETE #vh
	 WHERE ObjID = @rootmachineobjid
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RETURN -1
	END


	DELETE dbo.ViewHierarchy 
	 FROM dbo.ViewHierarchy A, dbo.Object B
	  WHERE A.ViewID = @dynaViewID
	  AND A.ObjID = B.ObjID
	  AND B.RootSrvObjID = @rootsrvobjid

	  AND B.ObjID <> @rootmachineobjid
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
	

	DELETE dbo.ViewServerObject
	 WHERE ViewID = @dynaViewID
	 AND SrvObjID = @rootsrvobjid

	 AND SrvObjID <> @rootmachineobjid
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RETURN -1
	END


	INSERT dbo.ViewHierarchy (ViewID, ObjID, ParentObjID, IconID, ModificationTime, Status)
	 SELECT @dynaViewID, ObjID, ParentObjID, IconID, @mt, 0
	  FROM #vh
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RETURN -1
	END


	INSERT dbo.ViewServerObject (ViewID, SrvObjID, MachObjID, IconID, ModificationTime, Status)
	 SELECT @dynaViewID, @rootsrvobjid, @rootmachineobjid, IconID, @mt, 0
	  FROM dbo.Object A, dbo.ObjectType B
	   WHERE A.ObjID = @rootsrvobjid
	   AND A.TypeID = B.TypeID
	   AND A.ObjID <> @rootmachineobjid
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
END
ELSE
BEGIN


	IF EXISTS (SELECT 1 FROM dbo.ViewHierarchy WHERE ViewID = @dynaViewID AND ObjID =@rootmachineobjid AND Status&0x08000000 = 0)
	BEGIN
		RAISERROR ('UpdateDVAddSrvObjToView: there is a machine object in an application only view', 10,-1)
		exec master..nqp_sp_error @pidx
		RETURN -1
	END

	IF (@ViewName<>@ViewType)
	BEGIN
		exec master..nqp_sp_done @pidx, @stime
		RETURN 0
	END


	INSERT #vh (ObjID, ParentObjID, IconID)
	 SELECT A.ObjID, A.ParentObjID, IconID
	  FROM dbo.ViewHierarchy A (NOLOCK), dbo.Object B (NOLOCK)
	   WHERE ViewID = 0
	   AND A.Status & 0x0800000 = 0
	   AND B.Status & 0x0800000 = 0
	   AND A.ObjID = B.ObjID
	   AND B.RootMachineObjID = @rootmachineobjid
	   AND B.RootSrvObjID = @rootsrvobjid
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RETURN -1
	END


	UPDATE #vh
	 SET ParentObjID = @dynaViewObjID
	  WHERE ObjID = @rootsrvobjid
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RETURN -1
	END


	DELETE dbo.ViewHierarchy 
	 FROM dbo.ViewHierarchy A, dbo.Object B
	  WHERE A.ViewID = @dynaViewID
	  AND A.ObjID = B.ObjID
	  AND B.RootSrvObjID = @rootsrvobjid
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
	

	DELETE dbo.ViewServerObject
	 WHERE ViewID = @dynaViewID
	 AND SrvObjID = @rootsrvobjid
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RETURN -1
	END


	INSERT dbo.ViewHierarchy (ViewID, ObjID, ParentObjID, IconID, ModificationTime, Status)
	 SELECT @dynaViewID, ObjID, ParentObjID, IconID, @mt, 0
	  FROM #vh
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RETURN -1
	END


	INSERT dbo.ViewServerObject (ViewID, SrvObjID, MachObjID, IconID, ModificationTime, Status)
	 SELECT @dynaViewID, @rootsrvobjid, @rootmachineobjid, IconID, @mt, 0
	  FROM dbo.Object A, dbo.ObjectType B
	   WHERE A.ObjID = @rootsrvobjid
	   AND A.TypeID = B.TypeID
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
	
END

UPDATE dbo.Object
 SET ModificationTime = @mt
  WHERE RootMachineObjID = @rootmachineobjid
  AND RootSrvObjID = @rootsrvobjid
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RETURN -1
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


