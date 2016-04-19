IF OBJECT_ID ( 'dbo.ChangeCustomViewName', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[ChangeCustomViewName]
GO


CREATE PROCEDURE [dbo].[ChangeCustomViewName]
	@viewname varchar(20),
	@newviewname varchar(20)
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @viewid int, @rootobjid int, @mt int
DECLARE @stime int, @pidx int

EXEC master..nq_time @mt output

exec master..nqp_sp_try 'ChangeCustomViewName', @pidx output, @stime output

IF (@newviewname IS NULL OR @newviewname = '')
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR ('ChangeCustomViewName: new view name not defined',18,-1)
  RETURN -1
END

SELECT @viewid=ViewID, @rootobjid = RootObjID FROM dbo.Views (NOLOCK) WHERE Name = @viewname
IF (@@ROWCOUNT <> 1 OR @@ERROR <> 0)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR ('ChangeCustomViewName: view %s does not exist',18,-1,@viewname)
  RETURN -1
END

BEGIN TRANSACTION ChangeCustomViewName
SAVE TRANSACTION ChangeCustomViewName


IF (@viewname <> @newviewname)
BEGIN
  UPDATE dbo.Views 
    Set Name = @newviewname 
    WHERE ViewID = @viewid
  IF (@@ERROR <> 0)
  BEGIN
    ROLLBACK TRANSACTION ChangeCustomViewName
    COMMIT TRANSACTION ChangeCustomViewName
    RAISERROR ('ChangeCustomViewName: fail to update view %d with new name %s',
               18,-1,@viewid,@newviewname)
    exec master..nqp_sp_error @pidx
    RETURN -1
  END

  UPDATE dbo.Object
    Set Name = @newviewname
    WHERE ObjID = @rootobjid
  IF (@@ERROR <> 0)
  BEGIN
    ROLLBACK TRANSACTION ChangeCustomViewName
    COMMIT TRANSACTION ChangeCustomViewName
    RAISERROR ('ChangeCustomViewName: fail to update obj %d with new name %s',
               18,-1,@rootobjid,@newviewname)
    exec master..nqp_sp_error @pidx
    RETURN -1
  END
END

COMMIT TRANSACTION ChangeCustomViewName
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


