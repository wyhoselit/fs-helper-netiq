IF OBJECT_ID ( 'dbo.CreateMachineMntHistory', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateMachineMntHistory]
GO


CREATE PROCEDURE [dbo].[CreateMachineMntHistory]
  @mnthid int output,
  @mcmachineobjid int,
  @status int,
  @mnttype int,
  @mntlevel int

WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
DECLARE @now int, @operation varchar(40), @machinename varchar(128)
Declare @LastStartTime int, @LastStopTime int
Select @LastStartTime=0, @LastStopTime=0
EXEC master..nq_now @now output

exec master..nqp_sp_try 'CreateMachineMntHistory', @pidx output, @stime output


IF (@status IS NULL) OR (@status NOT IN (0,1,2,4))
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('CreateMachineMntHistory: invalid null status', 18, -1)
  RETURN -1
END


IF NOT EXISTS (SELECT MCMachineObjID FROM dbo.MCVersLang (NOLOCK) WHERE MCMachineObjID=@mcmachineobjid)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('CreateMachineMntHistory: invalid mcmachineobjid %d', 18, -1, @mcmachineobjid)
  RETURN -1
END

IF (@status = 2)
  SELECT @operation = 'Pending-Start-Maintenance'
IF (@status = 4)
  SELECT @operation = 'Pending-Stop-Maintenance'

IF (@status = 1)
  SELECT @operation = 'Start-Maintenance'
IF (@status = 0)
  SELECT @operation = 'Stop-Maintenance'

IF (@mnttype > 1) 
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('CreateMachineMntHistory: invalid maintenance type %d', 18, -1, @mnttype)
  RETURN -1
END

IF (@mntlevel > 1)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('CreateMachineMntHistory: invalid maintenance level %d', 18, -1, @mntlevel)
  RETURN -1
END

SELECT @machinename = O.Name
FROM dbo.Object O (NOLOCK), dbo.MCVersLang M (NOLOCK)
  WHERE O.ObjID = M.MCMachineObjID
  AND M.MCMachineObjID = @mcmachineobjid
  AND O.Status & 0x08000000 = 0


Begin
	Select @LastStartTime =MAX(LogTime) From dbo.MachineMntHistory Where MCMachineObjID=@mcmachineobjid AND Operation ='Pending-Start-Maintenance'
		AND MntType=@mnttype And MntLevel=@mntlevel GROUP BY LogTime
	Select @LastStopTime =MAX(LogTime) From dbo.MachineMntHistory Where MCMachineObjID=@mcmachineobjid AND Operation ='Pending-Stop-Maintenance'
		AND MntType=@mnttype And MntLevel=@mntlevel GROUP BY LogTime

	IF ((@LastStopTime=0 And @LastStartTime=0)  OR @status >1)
  	  INSERT INTO dbo.MachineMntHistory (MCMachineObjID, UserID, MCMachineName, Operation, LogTime, MntType, MntLevel)
	  VALUES(@mcmachineobjid, SUSER_SID(), @machinename, @operation, @now, @mnttype, @mntlevel)

	ELSE
	IF @status =0 
		if (@LastStopTime<@LastStartTime)
		  INSERT INTO dbo.MachineMntHistory (MCMachineObjID, UserID, MCMachineName, Operation, LogTime, MntType, MntLevel)
		  VALUES(@mcmachineobjid, SUSER_SID(), @machinename, 'Stop-Maintenance', @now, @mnttype, @mntlevel)
		else
		  Update dbo.MachineMntHistory Set Operation ='Stop-Maintenance'
			Where MCMachineObjID=@mcmachineobjid AND Operation ='Pending-Stop-Maintenance'
			AND MntType=@mnttype And MntLevel=@mntlevel
	ELSE 
		if (@LastStopTime>@LastStartTime)
		  INSERT INTO dbo.MachineMntHistory (MCMachineObjID, UserID, MCMachineName, Operation, LogTime, MntType, MntLevel)
		  VALUES(@mcmachineobjid, SUSER_SID(), @machinename, 'Start-Maintenance', @now, @mnttype, @mntlevel)
		else
		  Update dbo.MachineMntHistory Set Operation ='Start-Maintenance'
			Where MCMachineObjID=@mcmachineobjid AND Operation ='Pending-Start-Maintenance'
			AND MntType=@mnttype And MntLevel=@mntlevel
END

IF (@@ERROR<>0)
BEGIN
  RAISERROR('CreateMachineMntHistory: Failed to create history entry for objid %d', 18, -1, @mcmachineobjid)
  exec master..nqp_sp_error @pidx
  RETURN -1
END
SELECT @mnthid = @@IDENTITY
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


