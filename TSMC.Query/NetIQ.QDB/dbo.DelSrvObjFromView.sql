IF OBJECT_ID ( 'dbo.DelSrvObjFromView', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DelSrvObjFromView]
GO


CREATE PROCEDURE [dbo].[DelSrvObjFromView]
	@viewid int,
	@srvname varchar(128)
WITH ENCRYPTION
AS

SET NOCOUNT ON
DECLARE @objid int, @level int, @mt int
DECLARE @stime int, @pidx int

exec master..nqp_sp_try 'DelSrvObjFromView', @pidx output, @stime output

EXEC master..nq_time @mt out


SELECT @objid=O.ObjID
  FROM dbo.Object O (NOLOCK), dbo.ViewHierarchy V (NOLOCK)
  WHERE V.ViewID = @viewid
  AND O.ObjID = V.ObjID
  AND O.Name = @srvname
  AND O.Status&0x08000000=0
  AND V.Status&0x08000000=0
IF (@@ROWCOUNT <> 1) 
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR ('DelSrvObjFromView: server object %s does not exist in view %d',
  	     18,-1,@srvname,@viewid)
  RETURN 0
END

BEGIN TRANSACTION DelSrvObjFromView
SAVE TRANSACTION DelSrvObjFromView


CREATE TABLE #T (objid int, lev int)
IF (@@ERROR<>0)
BEGIN
  ROLLBACK TRANSACTION DelSrvObjFromView
  COMMIT TRANSACTION DelSrvObjFromView
  exec master..nqp_sp_error @pidx
  RAISERROR('DelSrvObjFromView: failed to create #T',18,-1)
  RETURN -1
END

CREATE TABLE #S (objid int)
IF (@@ERROR<>0)
BEGIN
  ROLLBACK TRANSACTION DelSrvObjFromView
  COMMIT TRANSACTION DelSrvObjFromView
  exec master..nqp_sp_error @pidx
  RAISERROR('DelSrvObjFromView: failed to create #S',18,-1)
  RETURN -1
END

INSERT INTO #T VALUES (@objid,1)
SELECT @level = 1
DECLARE @myerror int, @myrowcount int
WHILE @level > 0
BEGIN
  IF EXISTS (SELECT * FROM #T WHERE lev = @level) 
  BEGIN
    SELECT @objid=objid FROM #T WHERE lev = @level
	INSERT #S (objid) SELECT objid FROM #T where lev = @level AND objid = @objid
    DELETE FROM #T WHERE lev = @level AND objid = @objid
    INSERT #T
      SELECT ObjID, @level+1
      FROM dbo.ViewHierarchy
      WHERE ViewID = @viewid AND ParentObjID = @objid
       AND Status & 0x08000000 <> 0x08000000
    SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
    IF (@myerror <> 0)
    BEGIN
	  ROLLBACK TRANSACTION DelSrvObjFromView
	  COMMIT TRANSACTION DelSrvObjFromView
	  exec master..nqp_sp_error @pidx
	  RAISERROR('DelSrvObjFromView: failed to SELECT ObjID, @level+1 FROM dbo.ViewHierarchy',18,-1)
	  RETURN -1	
    END
    IF (@myrowcount > 0)
      SELECT @level = @level + 1
  END
  ELSE
      SELECT @level = @level -1
END

UPDATE dbo.ViewHierarchy
  SET dbo.ViewHierarchy.Status = dbo.ViewHierarchy.Status | 0x08000000,
  ModificationTime=@mt
  FROM #S
  WHERE #S.objid = dbo.ViewHierarchy.ObjID
  AND ViewID = @viewid	
IF (@@ROWCOUNT <> 1 OR @@ERROR <> 0)
BEGIN
  ROLLBACK TRANSACTION DelSrvObjFromView
  COMMIT TRANSACTION DelSrvObjFromView
  exec master..nqp_sp_error @pidx
  RAISERROR('DelSrvObjFromView: failed to delete server object %s from view %d',
	     18,-1,@srvname,@viewid)
  RETURN -1
END

COMMIT TRANSACTION DelSrvObjFromView
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


