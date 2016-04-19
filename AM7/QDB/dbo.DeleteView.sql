IF OBJECT_ID ( 'dbo.DeleteView', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteView]
GO


CREATE PROCEDURE [dbo].[DeleteView]
	@name varchar(20)
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @rc int, @viewid int, @rootobjid int, @srcviewid int, @cnt int, @mt int
DECLARE @stime int, @pidx int

exec master..nqp_sp_try 'DeleteView', @pidx output, @stime output

EXEC master..nq_time @mt output

BEGIN TRANSACTION

SELECT @viewid=ViewID, @rootobjid=RootObjID, @srcviewid=MapID
  FROM dbo.Views (NOLOCK)
  WHERE Name = @name
IF (@@ROWCOUNT <> 1)
BEGIN
  ROLLBACK TRANSACTION
  exec master..nqp_sp_error @pidx
  RAISERROR('DeleteView: view %s does not exist',18,-1,@name)
  RETURN -1
END


IF EXISTS (SELECT * FROM dbo.MonitoringPolicy WHERE ViewID = @viewid)
BEGIN
  ROLLBACK TRANSACTION
  exec master..nqp_sp_error @pidx
  RAISERROR('DeleteView: All MonitoringPolicy must be deleted before View=%s can be deleted',18,-1,@name)
  RETURN -1
END
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION
	exec master..nqp_sp_error @pidx
	RAISERROR('DeleteView: failed in IF EXISTS (SELECT * FROM dbo.MonitoringPolicy WHERE ViewID = @viewid)',
		18,-1)
	RETURN -1
END


IF (@viewid = 0)
BEGIN
  ROLLBACK TRANSACTION
  exec master..nqp_sp_error @pidx
  RAISERROR('DeleteView: MASTER view cannot be deleted',18,-1)
  RETURN -1
END

IF (@srcviewid IS NULL)
BEGIN
  
  SELECT @cnt=COUNT(*) FROM dbo.ViewHierarchy (NOLOCK) WHERE ViewID = @viewid AND Status & 0x08000000 <> 0x08000000
  IF (@cnt > 1)
  BEGIN
    ROLLBACK TRANSACTION
    exec master..nqp_sp_error @pidx
    RAISERROR ('DeleteView: standard view %s not empty',18,-1,@name)
    RETURN -1
  END

  SELECT @cnt=COUNT(*) FROM dbo.Views (NOLOCK) WHERE MapID = @viewid
  IF (@cnt >= 1)
  BEGIN
    ROLLBACK TRANSACTION
    exec master..nqp_sp_error @pidx
    RAISERROR ('DeleteView: %d derived views exists for standard view %s',18,-1,@cnt,@name)
    RETURN -1
  END
END

DELETE dbo.SRoleView WHERE ViewID = @viewid
IF (@@ERROR <> 0)
BEGIN
    ROLLBACK TRANSACTION
    exec master..nqp_sp_error @pidx
    RAISERROR ('DeleteView: failed to delete SRoleView for view %s',18,-1,@name)
    RETURN -1
END

DELETE dbo.SRoleRight WHERE ViewID = @viewid
IF (@@ERROR <> 0)
BEGIN
    ROLLBACK TRANSACTION
    exec master..nqp_sp_error @pidx
    RAISERROR ('DeleteView: failed to delete SRoleRight for view %s',18,-1,@name)
    RETURN -1
END


UPDATE dbo.Object
	SET dbo.Object.Status = dbo.Object.Status | 0x08000000
	FROM dbo.ViewHierarchy V1 (NOLOCK)
	WHERE dbo.Object.ObjID = V1.ObjID
	AND V1.ViewID = @viewid
	AND dbo.Object.Status & 0x08000000 = 0
	AND dbo.Object.ObjID NOT IN (SELECT DISTINCT ObjID FROM dbo.ViewHierarchy (NOLOCK) WHERE ViewID<>@viewid AND Status&0x08000000=0)
IF (@@ERROR <> 0)
BEGIN
  ROLLBACK TRANSACTION
  exec master..nqp_sp_error @pidx
  RAISERROR('DeleteView: failed to delete server group objects from object table for view %d',18,-1,@viewid)
  RETURN -1
END

DELETE dbo.ViewHierarchy WHERE ViewID = @viewid
IF (@@ERROR <> 0)
BEGIN
    ROLLBACK TRANSACTION
    exec master..nqp_sp_error @pidx
    RAISERROR ('DeleteView: failed to delete view hierarchy for view %s',18,-1,@name)
    RETURN -1
END

DELETE dbo.ViewServerObject WHERE ViewID = @viewid
IF (@@ERROR <> 0)
BEGIN
    ROLLBACK TRANSACTION
    exec master..nqp_sp_error @pidx
    RAISERROR ('DeleteView: failed to delete view server object for view %s',18,-1,@name)
    RETURN -1
END

UPDATE dbo.Rules
 SET CreateTime = -1
  FROM dbo.Rules A, dbo.Query B
   WHERE B.ViewID = @viewid
   AND A.RuleID = B.RuleID
IF (@@ERROR <> 0)
BEGIN
  ROLLBACK TRANSACTION
  exec master..nqp_sp_error @pidx
  RAISERROR('DeleteView: failed to mark the rule for deletion for view %s',18,-1,@name)
  RETURN -1
END

DELETE dbo.Query WHERE ViewID = @viewid
IF (@@ERROR <> 0)
BEGIN
  ROLLBACK TRANSACTION
  exec master..nqp_sp_error @pidx
  RAISERROR('DeleteView: failed to delete query for view %s',18,-1,@name)
  RETURN -1
END

DELETE dbo.Rules
 WHERE CreateTime = -1
IF (@@ERROR <> 0)
BEGIN
  ROLLBACK TRANSACTION
  exec master..nqp_sp_error @pidx
  RAISERROR('DeleteView: failed to delete rules for view %s',18,-1,@name)
  RETURN -1
END


DELETE dbo.Views WHERE ViewID = @viewid
IF (@@ERROR <> 0)
BEGIN
  ROLLBACK TRANSACTION
  exec master..nqp_sp_error @pidx
  RAISERROR('DeleteView: failed to delete views for view %s',18,-1,@name)
  RETURN -1
END



COMMIT TRANSACTION
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


