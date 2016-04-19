IF OBJECT_ID ( 'dbo.UpdateMSDesignation', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateMSDesignation]
GO


CREATE PROCEDURE [dbo].[UpdateMSDesignation]
	@machinename varchar(128),
	@primary_objid int,
	@secondary_objid int,
	@flag int, 
	@primary_uuid varbinary(255) OUTPUT,
	@secondary_uuid varbinary(255) OUTPUT
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int, @rc int
DECLARE @primary_msid int, @secondary_msid int, @machineobjid int
exec master..nqp_sp_try 'UpdateMSDesignation', @pidx output, @stime output
SELECT @machinename = UPPER(@machinename)
SELECT @machineobjid = ObjID FROM dbo.Object (NOLOCK) WHERE 
	 TypeID IN (SELECT TypeID From dbo.fnListAllMachineType(0))
	
	AND Name = @machinename AND Status & 0x08000000 <> 0x08000000 
IF (@@ROWCOUNT <> 1)  
BEGIN	






	exec master..nqp_sp_error @pidx
	RAISERROR('UpdateMSDesignation: machine with name= %s, does not exist, please create it',18,-1,@machinename)		
	RETURN -1
END
IF NOT EXISTS (SELECT * FROM dbo.MSDesignation (NOLOCK) WHERE MachineObjID = @machineobjid)
BEGIN	
	
	INSERT dbo.MSDesignation (MachineObjID)
	 VALUES (@machineobjid)
	IF (@@ERROR <>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('UpdateMSDesignation: Failed to insert into MSDesignation for MachineName = %s',18,-1,@machinename)		
		RETURN -1
	END
END
IF @primary_objid IS NOT NULL AND @primary_objid <> 0
BEGIN
	SELECT @primary_uuid = UUID, @primary_msid = MSID FROM dbo.MSStatus (NOLOCK) WHERE MachineObjID = @primary_objid 
	IF (@@ROWCOUNT<>1)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('UpdateMSDesignation: Failed to select primary UUID for MachineName = %s',18,-1,@machinename)		
		RETURN -1
	END
END
ELSE
	SET @primary_uuid = NULL
IF @secondary_objid IS NOT NULL AND @secondary_objid <> 0
BEGIN
	SELECT @secondary_uuid = UUID, @secondary_msid = MSID FROM dbo.MSStatus (NOLOCK) WHERE MachineObjID = @secondary_objid 
	IF (@@ROWCOUNT<>1)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('UpdateMSDesignation: Failed to select secondary UUID for MachineName = %s',18,-1,@machinename)		
		RETURN -1
	END
END
ELSE
	SET @secondary_uuid = NULL

UPDATE dbo.MSDesignation
 SET PrimaryMSID = CASE WHEN @flag & 0x1 = 0x1 THEN @primary_msid ELSE PrimaryMSID END,
     SecondaryMSID = CASE WHEN @flag & 0x2 = 0x2 THEN @secondary_msid ELSE SecondaryMSID END
  WHERE MachineObjID = @machineobjid
IF (@@ERROR <>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('UpdateMSDesignation: failed to update MSDesignation, machinename %s',18,-1,@machinename)
	RETURN -1
END
exec master..nqp_sp_done @pidx, @stime 
RETURN 0


GO


