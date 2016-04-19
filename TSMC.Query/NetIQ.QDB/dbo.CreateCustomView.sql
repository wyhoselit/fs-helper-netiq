IF OBJECT_ID ( 'dbo.CreateCustomView', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateCustomView]
GO


CREATE PROCEDURE [dbo].[CreateCustomView]
	@viewid int output,
	@rootobjid int output,
    @srcrootobjid int output,
	@baseviewid int output,
	@mapid int output,
	@srcviewid int,
	@name varchar(20)
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @rc int, @srcid int, @tid int
DECLARE @stime int, @pidx int

exec master..nqp_sp_try 'CreateCustomView', @pidx output, @stime output

SELECT @srcrootobjid=RootObjID, @mapid=MapID
  FROM dbo.Views (NOLOCK)
  WHERE ViewID = @srcviewid
IF (@@ROWCOUNT <> 1 OR @@ERROR <> 0)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('CreateCustomView: source view %d does not exist or @@error is not 0',18,-1,@srcviewid)
  RETURN -1
END
ELSE 
BEGIN

    SELECT @baseviewid = @srcviewid

END
IF (@mapid IS NULL)
 SELECT @mapid = @srcviewid

SELECT @viewid=ViewID, @srcid=MapID, @rootobjid=RootObjID
  FROM dbo.Views (NOLOCK)
  WHERE Name = @name
IF (@@ROWCOUNT = 1 OR @@ERROR <> 0)
BEGIN
    exec master..nqp_sp_error @pidx
    RAISERROR('CreateCustomView: view %s already exists and derived from view %d or @@ERROR is not 0.',
               18,-1,@name,@srcid)
    RETURN -1
END
ELSE
BEGIN
  BEGIN TRANSACTION CreateCustomView
  SAVE TRANSACTION CreateCustomView
  EXEC @rc = dbo.CreateView @viewid output, @rootobjid output, @name, @mapid
  IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
  BEGIN
    ROLLBACK TRANSACTION CreateCustomView
    COMMIT TRANSACTION CreateCustomView
	exec master..nqp_sp_error @pidx
    RAISERROR('CreateCustomView: failed to create initial view %s',18,-1,@name)
    RETURN -1 
  END
  COMMIT TRANSACTION CreateCustomView
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


