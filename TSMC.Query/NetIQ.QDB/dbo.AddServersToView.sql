IF OBJECT_ID ( 'dbo.AddServersToView', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[AddServersToView]
GO


CREATE PROCEDURE [dbo].[AddServersToView]
	@viewname varchar(20),
	@fromviewid int,
	@toparentgrpid int,
	@fromparentgrpid int,
	@nservers int,
	@flag int,	
	@srv1name varchar(128),  @status1 int output,
	@srv2name varchar(128),  @status2 int output,
	@srv3name varchar(128),  @status3 int output,
	@srv4name varchar(128),  @status4 int output,
	@srv5name varchar(128),  @status5 int output,
	@srv6name varchar(128),  @status6 int output,
	@srv7name varchar(128),  @status7 int output,
	@srv8name varchar(128),  @status8 int output,
	@srv9name varchar(128),  @status9 int output,
	@srv10name varchar(128), @status10 int output,
	@srv11name varchar(128), @status11 int output,
	@srv12name varchar(128), @status12 int output,
	@srv13name varchar(128), @status13 int output,
	@srv14name varchar(128), @status14 int output,
	@srv15name varchar(128), @status15 int output,
	@srv16name varchar(128), @status16 int output,
	@srv17name varchar(128), @status17 int output,
	@srv18name varchar(128), @status18 int output,
	@srv19name varchar(128), @status19 int output,
	@srv20name varchar(128), @status20 int output,
	@srv1objid  int = -1,
	@srv2objid  int = -1,
	@srv3objid  int = -1,
	@srv4objid  int = -1,
	@srv5objid  int = -1,
	@srv6objid  int = -1,
	@srv7objid  int = -1,
	@srv8objid  int = -1,
	@srv9objid  int = -1,
	@srv10objid int = -1,
	@srv11objid int = -1,
	@srv12objid int = -1,
	@srv13objid int = -1,
	@srv14objid int = -1,
	@srv15objid int = -1,
	@srv16objid int = -1,
	@srv17objid int = -1,
	@srv18objid int = -1,
	@srv19objid int = -1,
	@srv20objid int = -1
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @rootobjid int, @viewid int, @srcviewid int, @baseid int,@mt int,@rc int
DECLARE @stime int, @pidx int
EXEC master..nq_time @mt output
exec master..nqp_sp_try 'AddServersToView', @pidx output, @stime output

IF (@nservers < 1 OR @nservers > 20)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR ('AddServersToView: invalid @nservers %d',18,-1,@nservers)
	RETURN -1
END

BEGIN TRANSACTION AddServersToView
SAVE TRANSACTION AddServersToView

UPDATE dbo.ViewHierarchy
 SET ModificationTime = @mt
  WHERE ObjID IN (SELECT SrvObjID FROM dbo.ViewServerObject WHERE MachObjID = @toparentgrpid)
IF (@@ERROR <> 0) 
BEGIN
	ROLLBACK TRANSACTION AddServersToView
	COMMIT TRANSACTION AddServersToView
	exec master..nqp_sp_error @pidx
	RAISERROR ('AddServersToView: UPDATE dbo.ViewHierarchy',18,-1)
	RETURN -1
END
UPDATE dbo.ViewServerObject
 SET ModificationTime = @mt
  WHERE MachObjID = @toparentgrpid
IF (@@ERROR <> 0) 
BEGIN
	ROLLBACK TRANSACTION AddServersToView
	COMMIT TRANSACTION AddServersToView
	exec master..nqp_sp_error @pidx
	RAISERROR ('AddServersToView: UPDATE dbo.ViewServerObject',18,-1)
	RETURN -1
END
UPDATE dbo.Object SET Status = (Status|0x10000004) WHERE ObjID=@toparentgrpid 
IF (@@ERROR <> 0) 
BEGIN
	ROLLBACK TRANSACTION AddServersToView
	COMMIT TRANSACTION AddServersToView
	exec master..nqp_sp_error @pidx
	RAISERROR ('AddServersToView: UPDATE dbo.Object',18,-1)
    RETURN -1
END

SELECT @viewid=ViewID, @srcviewid=MapID, @rootobjid=RootObjID 
  FROM dbo.Views WHERE Name = @viewname
IF (@@ROWCOUNT <> 1 OR @@ERROR <> 0) 
BEGIN
  ROLLBACK TRANSACTION AddServersToView
  COMMIT TRANSACTION AddServersToView
  exec master..nqp_sp_error @pidx
  RAISERROR ('AddServersToView: view %s does not exist or not a derived view',18,-1,@viewname)
  RETURN -1
END

SELECT @baseid=MapID
  FROM dbo.Views WHERE ViewID = @fromviewid
IF (@@ROWCOUNT <> 1 OR @@ERROR <> 0) 
BEGIN
  ROLLBACK TRANSACTION AddServersToView
  COMMIT TRANSACTION AddServersToView
  exec master..nqp_sp_error @pidx
  RAISERROR ('AddServersToView: fromview %d does not exist',
             18,-1,@fromviewid)
  RETURN -1
END
ELSE
BEGIN
  IF (@baseid IS NULL)
      SELECT @baseid = @fromviewid

END

IF (@toparentgrpid IS NOT NULL)
BEGIN
  SELECT @rc = ObjID
    FROM dbo.ViewHierarchy

    WHERE ViewID = @viewid
	AND ObjID = @toparentgrpid
	AND Status & 0x08000000 <> 0x08000000
	IF (@@ROWCOUNT <> 1 OR @@ERROR <> 0) 
  BEGIN
    ROLLBACK TRANSACTION AddServersToView
    COMMIT TRANSACTION AddServersToView
	exec master..nqp_sp_error @pidx
    RAISERROR ('AddServersToView: group ID %d does not exist in view %s',
               18,-1,@toparentgrpid,@viewname)
    RETURN -1
  END
  SELECT @rootobjid = @toparentgrpid
END

IF NOT EXISTS (SELECT ObjID FROM dbo.ViewHierarchy WHERE ViewID=@fromviewid AND ObjID=@fromparentgrpid AND Status&0x08000000=0)
BEGIN
    ROLLBACK TRANSACTION AddServersToView
    COMMIT TRANSACTION AddServersToView
	exec master..nqp_sp_error @pidx
    RAISERROR ('AddServersToView: invalid fromparentgrpid %d in view %d',18,-1,@fromparentgrpid,@fromviewid)
    RETURN -1
END
IF (@@ERROR <> 0) 
BEGIN
    ROLLBACK TRANSACTION AddServersToView
    COMMIT TRANSACTION AddServersToView
    exec master..nqp_sp_error @pidx
    RAISERROR ('AddServersToView: SELECT ObjID FROM dbo.ViewHierarchy...',18,-1)
    RETURN -1
END

IF (@nservers > 0)
   EXEC @status1 = dbo.AddSrvObjToView @viewid, @rootobjid, @fromviewid, @srv1name,@fromparentgrpid,@srv1objid,@flag
IF (@nservers > 1)
   EXEC @status2 = dbo.AddSrvObjToView @viewid, @rootobjid, @fromviewid, @srv2name,@fromparentgrpid,@srv2objid,@flag
IF (@nservers > 2)
   EXEC @status3 = dbo.AddSrvObjToView @viewid, @rootobjid, @fromviewid, @srv3name,@fromparentgrpid,@srv3objid,@flag
IF (@nservers > 3)
   EXEC @status4 = dbo.AddSrvObjToView @viewid, @rootobjid, @fromviewid, @srv4name,@fromparentgrpid,@srv4objid,@flag
IF (@nservers > 4)
   EXEC @status5 = dbo.AddSrvObjToView @viewid, @rootobjid, @fromviewid, @srv5name,@fromparentgrpid,@srv5objid,@flag
IF (@nservers > 5)
   EXEC @status6 = dbo.AddSrvObjToView @viewid, @rootobjid, @fromviewid, @srv6name,@fromparentgrpid,@srv6objid,@flag
IF (@nservers > 6)
   EXEC @status7 = dbo.AddSrvObjToView @viewid, @rootobjid, @fromviewid, @srv7name,@fromparentgrpid,@srv7objid,@flag
IF (@nservers > 7)
   EXEC @status8 = dbo.AddSrvObjToView @viewid, @rootobjid, @fromviewid, @srv8name,@fromparentgrpid,@srv8objid,@flag
IF (@nservers > 8)
   EXEC @status9 = dbo.AddSrvObjToView @viewid, @rootobjid, @fromviewid, @srv9name,@fromparentgrpid,@srv9objid,@flag
IF (@nservers > 9)
   EXEC @status10 = dbo.AddSrvObjToView @viewid, @rootobjid, @fromviewid, @srv10name,@fromparentgrpid,@srv10objid,@flag
IF (@nservers > 10)
   EXEC @status11 = dbo.AddSrvObjToView @viewid, @rootobjid, @fromviewid, @srv11name,@fromparentgrpid,@srv11objid,@flag
IF (@nservers > 11)
   EXEC @status12 = dbo.AddSrvObjToView @viewid, @rootobjid, @fromviewid, @srv12name,@fromparentgrpid,@srv12objid,@flag
IF (@nservers > 12)
   EXEC @status13 = dbo.AddSrvObjToView @viewid, @rootobjid, @fromviewid, @srv13name,@fromparentgrpid,@srv13objid,@flag
IF (@nservers > 13)
   EXEC @status14 = dbo.AddSrvObjToView @viewid, @rootobjid, @fromviewid, @srv14name,@fromparentgrpid,@srv14objid,@flag
IF (@nservers > 14)
   EXEC @status15 = dbo.AddSrvObjToView @viewid, @rootobjid, @fromviewid, @srv15name,@fromparentgrpid,@srv15objid,@flag
IF (@nservers > 15)
   EXEC @status16 = dbo.AddSrvObjToView @viewid, @rootobjid, @fromviewid, @srv16name,@fromparentgrpid,@srv16objid,@flag
IF (@nservers > 16)
   EXEC @status17 = dbo.AddSrvObjToView @viewid, @rootobjid, @fromviewid, @srv17name,@fromparentgrpid,@srv17objid,@flag
IF (@nservers > 17)
   EXEC @status18 = dbo.AddSrvObjToView @viewid, @rootobjid, @fromviewid, @srv18name,@fromparentgrpid,@srv18objid,@flag
IF (@nservers > 18)
   EXEC @status19 = dbo.AddSrvObjToView @viewid, @rootobjid, @fromviewid,@srv19name,@fromparentgrpid,@srv19objid,@flag
IF (@nservers > 19)
   EXEC @status20 = dbo.AddSrvObjToView @viewid, @rootobjid, @fromviewid, @srv20name,@fromparentgrpid,@srv20objid,@flag
MYDONE:

EXEC master..nq_time @mt out

UPDATE dbo.modtime
  SET del=CASE WHEN @mt>del THEN @mt ELSE del END
  WHERE tabid=4 
IF (@@ERROR <> 0) 
BEGIN
	ROLLBACK TRANSACTION AddServersToView
	COMMIT TRANSACTION AddServersToView
	exec master..nqp_sp_error @pidx
	RAISERROR ('AddServersToView: UPDATE dbo.modtime',18,-1)
	RETURN -1
END
COMMIT TRANSACTION AddServersToView
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


