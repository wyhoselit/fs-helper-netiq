IF OBJECT_ID ( 'dbo.QLogon', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[QLogon]
GO


CREATE PROCEDURE [dbo].[QLogon]
	@username varchar(30),
	@viewid int,
	@machinename varchar(128), 
	@type int,
	@verstr varchar(255), 

	@machineobjid int output,
	@qdbupgradetime int output,
	@sitename varchar(255) output,
	@endpoint int = NULL,
	@ms_uuid varbinary(255) = NULL,
	@bInsertMSStatus int = 0
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @oldstatus int, @dummy int, @now int, @mt int, @userid varbinary(85)
DECLARE @stime int, @pidx int
DECLARE @vermajor varchar(10)
DECLARE @rc int
exec master..nqp_sp_try 'QLogon', @pidx output, @stime output

Select @vermajor = SubString(Version,1,3) from Version where Component = 'Repository'
Select @verstr   = SubString(@verstr,1,3) 
If (@verstr <> @vermajor)  
BEGIN
  exec master..nqp_sp_error @pidx
  If (@type = 1)
      RAISERROR('QLogon: wrong versions : UI version is %s  and database version is %s.', 18, -1, @verstr,@vermajor) 
  If (@type = 2)
      RAISERROR('QLogon: wrong versions : ms version is %s  and database version is %s.', 18, -1, @verstr,@vermajor) 
  If (@type <> 1 And @type <> 2)
      RAISERROR('QLogon: wrong versions : client version is %s  and database version is %s.', 18, -1, @verstr,@vermajor)       
  RETURN -1
END

SELECT @userid = SUSER_SID(), @machinename=UPPER(@machinename)
IF (@userid IS NULL)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('QLogon: invalid current login user', 18, -1 ) 
  RETURN -1
END

BEGIN TRANSACTION QLogon
SAVE TRANSACTION QLogon

EXEC master..nq_time @mt output
EXEC master..nq_now @now output


IF (@type = 2 )
BEGIN
  
  
  SELECT @oldstatus=Status, @machineobjid=ObjID FROM dbo.Object(TABLOCKX) 
	WHERE Name = @machinename AND TypeID IN (SELECT TypeID From dbo.fnListAllMachineType(3))
	AND Status&0x08000000=0	
  IF (@@ROWCOUNT <> 1)
  BEGIN
    EXEC @rc = dbo.CreateMachine @machineobjid output, @machinename, NULL, NULL, NULL, 0, 0  
    IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
    BEGIN
      ROLLBACK TRANSACTION QLogon 
      COMMIT TRANSACTION QLogon 
      exec master..nqp_sp_error @pidx
      RAISERROR('QLogon: CreateMachine for %s failed', 18, -1, @machinename)
      RETURN -1
    END  
    SELECT @oldstatus = Status FROM dbo.Object(NOLOCK) WHERE ObjID = @machineobjid
  END

  IF NOT EXISTS(SELECT * FROM dbo.MSStatus WHERE UUID = @ms_uuid) AND @bInsertMSStatus = 1
  BEGIN  
    IF (@@ERROR<>0)
    BEGIN
		ROLLBACK TRANSACTION QLogon
		COMMIT TRANSACTION QLogon
		exec master..nqp_sp_error @pidx
		RAISERROR('QLogon: failed IF NOT EXISTS(SELECT * FROM dbo.MSStatus WHERE UUID = @ms_uuid) AND @bInsertMSStatus = 1',18,-1)
		RETURN -1
    END	
    DELETE dbo.MSStatus 
     WHERE MachineObjID = @machineobjid
    IF (@@ERROR<>0)
    BEGIN
		ROLLBACK TRANSACTION QLogon
		COMMIT TRANSACTION QLogon
		exec master..nqp_sp_error @pidx
		RAISERROR('QLogon: failed to delete entry in MSStatus for Machine-> %s',18,-1,@machinename)
		RETURN -1
    END	
    INSERT dbo.MSStatus (MachineObjID, UUID)
     VALUES (@machineobjid, @ms_uuid)
    IF (@@ERROR<>0)
    BEGIN
		ROLLBACK TRANSACTION QLogon
		COMMIT TRANSACTION QLogon
		exec master..nqp_sp_error @pidx
		RAISERROR('QLogon: failed to create entry in MSStatus for Machine-> %s',18,-1,@machinename)
		RETURN -1
    END	
  END
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION QLogon
		COMMIT TRANSACTION QLogon
		exec master..nqp_sp_error @pidx
		RAISERROR('QLogon: failed IF NOT EXISTS(SELECT * FROM dbo.MSStatus WHERE UUID = @ms_uuid) AND @bInsertMSStatus = 1',18,-1)
		RETURN -1
	END	
  EXEC @rc = dbo.UpdateMSModificationTime @ms_uuid
  IF (@rc<>0 OR @rc IS NULL OR @@ERROR <> 0)
  BEGIN
	ROLLBACK TRANSACTION QLogon
	COMMIT TRANSACTION QLogon
	exec master..nqp_sp_error @pidx
	RAISERROR('QLogon: failed to execute UpdateMSModificationTime for Machine-> %s',18,-1,@ms_uuid)
	RETURN -1
  END	

  UPDATE dbo.Object SET 
			Status = @oldstatus | @type &
    CASE @type
      WHEN 1 
        THEN 0xFFFFFFEF  
      WHEN 2 
        THEN 0xFFFFFFDF 
    END
    WHERE ObjID = @machineobjid

  IF (@@ERROR <> 0)
  BEGIN
    ROLLBACK TRANSACTION QLogon
    COMMIT TRANSACTION QLogon
    exec master..nqp_sp_error @pidx
    RAISERROR('QLogon: failed to update status of machine %s',18,-1,@machinename)
    RETURN -1
  END
END
ELSE
BEGIN
  SELECT @machineobjid=0
END

IF ((@endpoint IS NULL) AND (NOT EXISTS (SELECT * FROM dbo.Logon WHERE UserID=SUSER_SID() AND MachineName=@machinename AND Type=@type AND EndPoint IS NULL))) OR
   ((@endpoint IS NOT NULL) AND (NOT EXISTS (SELECT * FROM dbo.Logon WHERE UserID=SUSER_SID() AND MachineName=@machinename AND Type=@type AND EndPoint=@endpoint)))
BEGIN
  INSERT dbo.Logon(UserID,ViewID,MachineName,Type,LogonTime, EndPoint)
      VALUES(SUSER_SID(), @viewid, @machinename, @type, @now, @endpoint)
  IF (@@ERROR<>0)
  BEGIN
    ROLLBACK TRANSACTION QLogon
    COMMIT TRANSACTION QLogon
    exec master..nqp_sp_error @pidx
    RAISERROR('QLogon: failed to create Logon entry for machine %s',18,-1,@machinename)
    RETURN -1
  END
END

SELECT @qdbupgradetime=UpgradeTime,@sitename=Name FROM dbo.Site


INSERT dbo.QLogonoffHistory(UserID, Type, MachineName, OnoffType, LogTime)
      VALUES(SUSER_SID(), @type, @machinename, 1, @now)
IF (@@ERROR <> 0)
BEGIN
  ROLLBACK TRANSACTION QLogon
  COMMIT TRANSACTION QLogon
  exec master..nqp_sp_error @pidx
  RAISERROR('QLogon: failed to add QLogonoffHistory entry for machine %s',18,-1,@machinename)
  RETURN -1
END

IF NOT EXISTS (SELECT 1 FROM dbo.SUserLookup WHERE SID = SUSER_SID())
BEGIN 
	INSERT dbo.SUserLookup (SID, SName)
		VALUES (SUSER_SID(), SUSER_SNAME())
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION QLogon
		COMMIT TRANSACTION QLogon
		exec master..nqp_sp_error @pidx
		RAISERROR('QLogon: failed to add QLogonoffHistory entry for machine %s',18,-1,@machinename)
		RETURN -1
	END
END

COMMIT TRANSACTION QLogon
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


