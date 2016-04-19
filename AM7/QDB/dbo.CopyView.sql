IF OBJECT_ID ( 'dbo.CopyView', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CopyView]
GO


CREATE PROCEDURE [dbo].[CopyView]
	@viewid int output,
	@baseviewid int output,
	@srcviewid int,
	@name varchar(20)
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @now int, @mt int, @rc int, @rootobjid int, @srcrootobjid int, @numrec int
DECLARE @stime int, @pidx int, @mapid int

exec master..nqp_sp_try 'CopyView', @pidx output, @stime output

BEGIN TRANSACTION CopyView
SAVE TRANSACTION CopyView

EXEC master..nq_now @now output
EXEC master..nq_time @mt output

EXEC @rc = dbo.CreateCustomView @viewid output, @rootobjid output, @srcrootobjid output,
				@baseviewid output, @mapid output, @srcviewid, @name
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
  ROLLBACK TRANSACTION CopyView
  COMMIT TRANSACTION CopyView
  exec master..nqp_sp_error @pidx
  RAISERROR('CopyView: failed to create initial view %s',18,-1,@name)
  RETURN -1
END

SELECT @numrec=COUNT(ObjID) 
  FROM dbo.ViewHierarchy 
  WHERE ViewID = @viewid
   AND Status & 0x08000000 <> 0x08000000
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION CopyView
	COMMIT TRANSACTION CopyView
	exec master..nqp_sp_error @pidx
	RAISERROR('CopyView: failed to select ViewHierarchy; view %s',18,-1,@name)
	RETURN -1
END

IF (@numrec > 1)
BEGIN
  
  INSERT dbo.ViewHierarchy (ViewID, ObjID, ParentObjID, IconID, ModificationTime)
    SELECT @viewid, ObjID, ParentObjID, IconID, @mt
    FROM dbo.ViewHierarchy
    WHERE ViewID = @srcviewid AND ParentObjID IS NOT NULL AND
      ObjID NOT IN (SELECT ObjID   
	                 FROM dbo.ViewHierarchy 
					  WHERE ViewID = @viewid 
	                   AND Status & 0x08000000 <> 0x08000000)
END
ELSE
BEGIN
  
  INSERT dbo.ViewHierarchy (ViewID, ObjID, ParentObjID, IconID, ModificationTime)
    SELECT @viewid,ObjID, ParentObjID, IconID, @mt
    FROM dbo.ViewHierarchy 
    WHERE ViewID = @srcviewid AND ParentObjID IS NOT NULL
	 AND Status & 0x08000000 <> 0x08000000
END
IF (@@ERROR <> 0)
BEGIN
  ROLLBACK TRANSACTION CopyView
  COMMIT TRANSACTION CopyView
  exec master..nqp_sp_error @pidx
	RAISERROR('CopyView: INSERT dbo.ViewHierarchy  failed %s from source view %d',18,-1,@name,@srcviewid)
  RETURN -1
END

UPDATE dbo.ViewHierarchy
  SET ParentObjID = @rootobjid, ModificationTime=@mt
  WHERE ViewID = @viewid AND ParentObjID = @srcrootobjid
IF (@@ERROR <> 0)
BEGIN
  ROLLBACK TRANSACTION CopyView
  COMMIT TRANSACTION CopyView
  exec master..nqp_sp_error @pidx
  RAISERROR('CopyView: failed to replace root object ID for view %s',18,-1,@name)
  RETURN -1
END

COMMIT TRANSACTION CopyView
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


