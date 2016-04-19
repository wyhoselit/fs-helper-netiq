IF OBJECT_ID ( 'dbo.CreateMachine', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateMachine]
GO


CREATE PROCEDURE [dbo].[CreateMachine]
	@machineobjid int output,
	@machinename varchar(128 ),
	@timezone int = NULL,
	@daylight int = NULL,
	@activetimezone int = NULL,
	@autodisc int = 0,
	@machtype int = 0	
WITH ENCRYPTION
AS

SET NOCOUNT ON
DECLARE @now int, @rc int, @objid int, @dummy int, @status int, @typeid int
DECLARE @stime int, @pidx int
EXEC master..nq_now @now output
exec master..nqp_sp_try 'CreateMachine', @pidx output, @stime output

SELECT @machinename=UPPER(@machinename)

BEGIN TRANSACTION CreateMachine
SAVE TRANSACTION CreateMachine
SELECT @dummy = 1 FROM dbo.Object (TABLOCKX)
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION CreateMachine
	COMMIT TRANSACTION CreateMachine
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateMachine: dbo.Object (TABLOCKX) failed for machine %s', 18, -1, @machinename)
	RETURN -1
END


if Exists (SELECT * FROM dbo.licensesum (NOLOCK) WHERE id = 163 AND qty^0xAFB =0)
Begin
if (@machtype = 0) 
BEGIN
	declare @qty int, @expires int, @machines int
	Select @machines = count(*) From dbo.Object (NOLOCK) WHERE TypeID = 2 
		AND Status & 0x08000000 <> 0x08000000
	if Exists (SELECT * FROM dbo.licensesum (NOLOCK) WHERE id = 155 
			AND (expiration^0xAFB  = 0xFFFFFFFF 
			OR expiration^0xAFB  > @now )	)
	BEGIN	
		SELECT @qty = sum(qty^0xAFB)-5 FROM dbo.licensesum (NOLOCK)
		  WHERE id = 155 
			AND (expiration^0xAFB  = 0xFFFFFFFF 
			OR expiration^0xAFB  > @now )
		IF (@qty > 30) 
			SET @qty = 30
		IF (@qty <= @machines ) 
		BEGIN
			ROLLBACK TRANSACTION CreateMachine
			COMMIT TRANSACTION CreateMachine
			exec master..nqp_sp_error @pidx
			SELECT @machines= @machines+1
			RAISERROR('CreateMachine: Number of machines %d in QDB exceeds number of Limited License %d', 18, -1, @machines, @qty)
			RETURN -1 
		END		
	END
END
END

EXEC @rc = dbo.InitMasterView
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION CreateMachine
	COMMIT TRANSACTION CreateMachine
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateMachine: InitMasterView failed for machine %s', 18, -1, @machinename)
	RETURN -1
END

SELECT @objid = NULL, @typeid= TypeID from dbo.fnListAllMachineType(0) Where machtype =@machtype

SELECT @objid = O.ObjID, @status = O.Status
	FROM dbo.Object O, dbo.ViewHierarchy V
	WHERE O.Name = @machinename
	AND  O.TypeID = @typeid
	AND  O.ObjID=V.ObjID
	AND  V.ViewID = 0  
	AND  O.Status & 0x08000000=0 
	AND  V.Status & 0x08000000=0
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION CreateMachine
	COMMIT TRANSACTION CreateMachine
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateMachine: SELECT @objid = O.ObjID, @status = O.Status failed for machine %s', 18, -1, @machinename)
	RETURN -1
END



IF (@objid IS NOT NULL AND
	(	(@status&0x80000000=0 AND @machtype in (SELECT machtype From dbo.fnListAllMachineType(3)) )
		OR
		(@status&0x80000000<>0 AND @machtype in (SELECT machtype From dbo.fnListAllMachineType(4)))
))
BEGIN
	
	SELECT @machineobjid = @objid


	GOTO SETTZ
END 
DECLARE @platform int  
SELECT @platform = 0  
EXEC @rc = dbo.CreateObject @objid output, @machinename, @typeid ,
	@now, 0, @platform,  0,
	@objid,
	null, null, null, null,
	null, null, null, null
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION CreateMachine 
	COMMIT TRANSACTION CreateMachine 
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateMachine: CreateObject for %s failed',18,-1,@machinename)
	RETURN -1
END
IF NOT EXISTS (SELECT * FROM dbo.MSDesignation WHERE MachineObjID = @objid)
BEGIN
	INSERT dbo.MSDesignation (MachineObjID)
		VALUES (@objid)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION CreateMachine 
		COMMIT TRANSACTION CreateMachine 
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateMachine: Failed to insert into MSDesignation the Machinename = %s',18,-1,@machinename)
		RETURN -1
	END
END
SELECT @machineobjid = @objid
UPDATE dbo.Object 
	SET RootMachineObjID=@objid, 
	RootSrvObjID=@objid,
	Status = CASE @machtype WHEN 0 THEN Status&0x7FFFFFFF 
				WHEN 1 THEN Status|0x80000000   
				WHEN 2 THEN Status|0x01000000 	
				ELSE Status|0x81000000 END	
	WHERE ObjID=@objid
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CreateMachine
	COMMIT TRANSACTION CreateMachine
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateMachine: Failed to update rootmachineobjid for machine %s',18,-1,@machinename)
	RETURN -1
END
EXEC @rc = dbo.CreateViewHierarchy 0 ,@objid,1 ,NULL
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION CreateMachine
	COMMIT TRANSACTION CreateMachine
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateMachine: CreateViewHierarchy for %s failed',18,-1,@machinename)
	RETURN -1
END


IF (@machtype < 2 )
Begin
	IF (@autodisc = 1)
		UPDATE dbo.Object 
			SET Status = Status | 0x00111000 
			WHERE ObjID=@objid
	ELSE
		UPDATE dbo.Object 
			SET Status = Status | 0x00011000 
			WHERE ObjID=@objid
	IF (@@ERROR <> 0)
	BEGIN 
		ROLLBACK TRANSACTION CreateMachine
		COMMIT TRANSACTION CreateMachine
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateMachine: Failed to update Object.Status of machine %s',18,-1,@machinename)
		RETURN -1
	END
End
SETTZ:
IF NOT (@timezone IS NULL OR @daylight IS NULL OR @activetimezone IS NULL)
BEGIN
	EXEC @rc = dbo.setmachtimezone NULL, @machineobjid, @timezone, @daylight, @activetimezone
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION CreateMachine
		COMMIT TRANSACTION CreateMachine
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateMachine: setmachtimezone failed for %s',18,-1,@machinename)
		RETURN -1
	END
END

COMMIT TRANSACTION CreateMachine 




DELETE dbo.ObjectProp
 WHERE ObjID = @machineobjid 
 AND Name = 'CreateMachine'
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateMachine: deletion of existing CreateMachine ObjectProp failed for %s',18,-1,@machinename)
	RETURN 0
END

INSERT dbo.ObjectProp (ObjID, Name, Format, ValueStr, Status, MachineObjID)
 VALUES (@machineobjid, 'CreateMachine', 'String', 'Time added: '+CAST(GETDATE() AS VARCHAR), 1, @machineobjid)
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateMachine: insertion of new CreateMachine ObjectProp failed for %s',18,-1,@machinename)
	RETURN 0
END
UPDATE dbo.Object
 SET Status = Status|0x02000000
  WHERE ObjID = @machineobjid
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateMachine: failed to update status for Object table for %s',18,-1,@machinename)
	RETURN 0
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


