IF OBJECT_ID ( 'dbo.InitMasterView', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[InitMasterView]
GO


CREATE PROCEDURE [dbo].[InitMasterView]
WITH ENCRYPTION
AS
  SET NOCOUNT ON
  DECLARE @cnt int, @mt int, @now int, @viewid int
  DECLARE @stime int, @pidx int
  DECLARE @myerror int, @myrowcount int
  exec master..nqp_sp_try 'InitMasterView', @pidx output, @stime output

  SELECT @viewid=ViewID FROM dbo.Views WHERE ViewID = 0 
  SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
  IF (@myerror <> 0)
  BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('InitMasterView: failed to SELECT @viewid=ViewID FROM dbo.Views WHERE ViewID = 0', 18, -1)
	RETURN -1
  END
  IF (@myrowcount <> 1)
  BEGIN
    BEGIN TRANSACTION InitMasterView
    SAVE TRANSACTION InitMasterView
    EXEC master..nq_time @mt output
    EXEC master..nq_now @now output

    DELETE dbo.Object WHERE ObjID = 1 
    IF (@@ERROR <> 0)
    BEGIN
      ROLLBACK TRANSACTION InitMasterView
      COMMIT TRANSACTION InitMasterView
      exec master..nqp_sp_error @pidx
      RAISERROR('InitMasterView: failed to DELETE dbo.Object WHERE ObjID = 1', 18, -1)
      RETURN -1
    END
    SET IDENTITY_INSERT Object ON
    INSERT dbo.Object (ObjID,Name,TypeID,DiscoveryTime,Status,Platform,Proxy,
			C1EventCount,C2EventCount,C3EventCount,C4EventCount,
			JobCount,RootMachineObjID,String1,String2,String3,
			String4,String5,String6,String7,String8,
			ModificationTime)
      VALUES (1 ,
              'Master' ,
              1 ,
              @now,
              0,
	      0,
              0,
              0, 0, 0, 0,
              0,
              NULL,
              NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL,
              @mt)

    IF (@@ERROR <> 0)
    BEGIN
      ROLLBACK TRANSACTION InitMasterView
      COMMIT TRANSACTION InitMasterView
      exec master..nqp_sp_error @pidx
      RAISERROR('InitMasterView: failed to INSERT Master object into dbo.Object', 18, -1)
      RETURN -1
    END

    SET IDENTITY_INSERT Object OFF
    SET IDENTITY_INSERT Views ON
    INSERT dbo.Views (ViewID, Name, CreateUserID, CreateTime, MapID, 
		      RootObjID, ModificationTime)
      VALUES (0 ,
              'Master' ,
              1 ,
              @now,
              NULL,
              1 ,
	          @mt)
    IF (@@ERROR <> 0)
    BEGIN
      ROLLBACK TRANSACTION InitMasterView
      COMMIT TRANSACTION InitMasterView
      exec master..nqp_sp_error @pidx
      RAISERROR('InitMasterView: failed to INSERT Master view into dbo.Views', 18, -1)
      RETURN -1
    END

    SET IDENTITY_INSERT Views OFF
    DELETE dbo.ViewHierarchy
    WHERE ViewID = 0  
    IF (@@ERROR <> 0)
    BEGIN
      ROLLBACK TRANSACTION InitMasterView
      COMMIT TRANSACTION InitMasterView
      exec master..nqp_sp_error @pidx
      RAISERROR('InitMasterView: failed to delete Master view from ViewHierarchy', 18, -1)
      RETURN -1
    END

    DECLARE @rc int
    EXEC @rc = dbo.CreateViewHierarchy 0 ,
                                       1 ,
                                       NULL,
                                       12
    IF (@rc <>0 OR @@ERROR <> 0 OR @rc IS NULL)
    BEGIN
	ROLLBACK TRANSACTION InitMasterView 
	COMMIT TRANSACTION InitMasterView 
	exec master..nqp_sp_error @pidx
	RAISERROR('InitMasterView: dbo.CreateViewHierarchy returns error', 18, -1)
	RETURN -1
    END 
    COMMIT TRANSACTION InitMasterView
    exec master..nqp_sp_done @pidx, @stime
    RETURN 0
  END

  exec master..nqp_sp_done @pidx, @stime
  RETURN 0


GO


