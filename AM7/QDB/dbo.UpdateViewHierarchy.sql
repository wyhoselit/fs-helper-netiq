IF OBJECT_ID ( 'dbo.UpdateViewHierarchy', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateViewHierarchy]
GO


CREATE PROCEDURE [dbo].[UpdateViewHierarchy]
	@viewid int,
	@objid int,
	@parentobjid int
WITH ENCRYPTION
AS

IF EXISTS (SELECT * FROM dbo.ViewHierarchy (NOLOCK) WHERE ViewID = @viewid AND ObjID = @objid and ParentObjID = @parentobjid AND Status&0x08000000=0)

	RETURN 0

DECLARE @mt int, @oldp int
EXEC master..nq_time @mt output
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'UpdateViewHierarchy', @pidx output, @stime output


IF (NOT ((@parentobjid IS NULL) OR (EXISTS (SELECT * FROM dbo.Object (NOLOCK) WHERE ObjID=@parentobjid AND Status&0x08000000=0))))
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('UpdateViewHierarchy: invalid parentobjid %d',18,-1,@parentobjid)
	RETURN -1
END

BEGIN TRANSACTION UpdateViewHierarchy
SAVE TRANSACTION UpdateViewHierarchy
SELECT @oldp=ParentObjID
	FROM dbo.ViewHierarchy
	WHERE ViewID=@viewid 
	AND ObjID=@objid
	AND Status & 0x08000000 <> 0x08000000
IF (@@ERROR<>0)
BEGIN 
	ROLLBACK TRANSACTION UpdateViewHierarchy
	COMMIT TRANSACTION UpdateViewHierarchy
	exec master..nqp_sp_error @pidx
	RAISERROR('UpdateViewHierarchy: failed to select from ViewHierarchy; old parentobjid=%d, objid %d, parentobjid %d',
		18,-1,@oldp,@objid,@parentobjid)
	RETURN -1
END

UPDATE dbo.Object
	SET ModificationTime=@mt
	WHERE ObjID=@objid OR ObjID=@oldp OR ObjID=@parentobjid
IF (@@ERROR<>0)
BEGIN 
	ROLLBACK TRANSACTION UpdateViewHierarchy
	COMMIT TRANSACTION UpdateViewHierarchy
	exec master..nqp_sp_error @pidx
	RAISERROR('UpdateViewHierarchy: failed to update mt of object old parentobjid=%d, objid %d, parentobjid %d',
		18,-1,@oldp,@objid,@parentobjid)
	RETURN -1
END

UPDATE dbo.ViewHierarchy
	SET ParentObjID=@parentobjid, ModificationTime=@mt
	WHERE ViewID=@viewid AND ObjID=@objid
IF (@@ROWCOUNT<>1 OR @@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION UpdateViewHierarchy
	COMMIT TRANSACTION UpdateViewHierarchy
	exec master..nqp_sp_error @pidx
	RAISERROR('UpdateViewHierarchy: failed to update viewhierarchy viewid %d, objid %d, parentobjid %d',
		18,-1,@viewid,@objid,@parentobjid)
	RETURN -1
END

COMMIT TRANSACTION UpdateViewHierarchy



UPDATE dbo.ViewServerObject 
	SET ModificationTime = @mt
	WHERE ViewID=@viewid AND (MachObjID=@objid OR SrvObjID = @objid)
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('UpdateViewHierarchy: failed to update ViewServerObject viewid %d, objid %d, parentobjid %d',
		18,-1,@viewid,@objid,@parentobjid)
	RETURN -1
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


