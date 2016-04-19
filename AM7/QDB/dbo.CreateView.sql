IF OBJECT_ID ( 'dbo.CreateView', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateView]
GO


CREATE PROCEDURE [dbo].[CreateView]
	@viewid int output,
	@rootobjid int output,
	@name varchar(20),
	@mapid int,
	@type varchar(40)= NULL
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @now int, @mt int, @rc int 
DECLARE @dummy int
DECLARE @stime int, @pidx int
DECLARE @b_dyna int
SET @b_dyna = 0
IF (@type IS NOT NULL)
	SET @b_dyna = 1
exec master..nqp_sp_try 'CreateView', @pidx output, @stime output

BEGIN TRANSACTION CreateView
SAVE TRANSACTION CreateView



SELECT @dummy=0 FROM dbo.Object (TABLOCKX)	 
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION CreateView
	COMMIT TRANSACTION CreateView
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateView: failed to dbo.Object (TABLOCKX)', 18, -1)
	RETURN -1
END
EXEC master..nq_now @now OUTPUT
EXEC master..nq_time @mt OUTPUT
EXEC @rc = dbo.InitMasterView
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
  ROLLBACK TRANSACTION CreateView
  COMMIT TRANSACTION CreateView
  exec master..nqp_sp_error @pidx
  RAISERROR('CreateView: failed to InitMasterView', 18, -1)
  RETURN -1
END

DECLARE @myerror int, @myrowcount int
SELECT @viewid=ViewID,@rootobjid=RootObjID
  FROM dbo.Views
  WHERE Name = @name
SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
IF (@myerror <> 0)
BEGIN 
  ROLLBACK TRANSACTION CreateView
  COMMIT TRANSACTION CreateView
  exec master..nqp_sp_error @pidx
  RAISERROR('CreateView: failed to SELECT @viewid=ViewID,@rootobjid=RootObjID FROM dbo.Views...', 18, -1)
  RETURN -1
END
IF (@myrowcount = 1)
BEGIN
  
  COMMIT TRANSACTION CreateView
  exec master..nqp_sp_done @pidx, @stime
  RETURN 0
END
DECLARE @platform int
SELECT @platform = 0 
EXEC @rc = dbo.CreateObject @rootobjid output, @name, 1 ,
		@now, 0,@platform,  0, NULL,
		NULL, NULL, NULL, NULL, 
		NULL, NULL, NULL, NULL
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
  ROLLBACK TRANSACTION CreateView
  COMMIT TRANSACTION CreateView
  exec master..nqp_sp_error @pidx
  RAISERROR('CreateView: failed to create root obj for view %s', 18, -1, @name)
  RETURN -1
END

UPDATE dbo.Object SET RootSrvObjID=@rootobjid WHERE ObjID=@rootobjid
IF (@@ERROR <> 0)
BEGIN 
  ROLLBACK TRANSACTION CreateView
  COMMIT TRANSACTION CreateView
  exec master..nqp_sp_error @pidx
  RAISERROR('CreateView: Failed to update rootsrvobjid for %s',18,-1,@name)
  RETURN -1
END

INSERT dbo.Views (Name, CreateUserID, CreateTime, MapID, RootObjID, ModificationTime, ViewType, Status)
  VALUES(@name, SUSER_SID(), @now, @mapid, @rootobjid, @mt, @type, @b_dyna)
IF (@@ERROR <> 0)
BEGIN
  ROLLBACK TRANSACTION CreateView
  COMMIT TRANSACTION CreateView
  exec master..nqp_sp_error @pidx
  RAISERROR('CreateView: failed to create view %s', 18, -1, @name)
  RETURN -1 
END


SELECT @viewid = ViewID FROM dbo.Views WHERE Name=@name AND RootObjID=@rootobjid
IF (@@ERROR <> 0)
BEGIN 
	ROLLBACK TRANSACTION CreateView
	COMMIT TRANSACTION CreateView
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateView: Failed to SELECT @viewid = ViewID FROM dbo.Views for %s',18,-1,@name)
	RETURN -1
END


EXEC @rc = dbo.CreateViewHierarchy @viewid, @rootobjid, NULL, 12
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
  ROLLBACK TRANSACTION CreateView
  COMMIT TRANSACTION CreateView
  exec master..nqp_sp_error @pidx
  RAISERROR('CreateView: failed to create viewhierarchy for view %s', 18, -1, @name)
  RETURN -1
END

COMMIT TRANSACTION CreateView
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


