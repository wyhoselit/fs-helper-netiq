IF OBJECT_ID ( 'dbo.UpdateObjectName', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateObjectName]
GO


CREATE PROCEDURE [dbo].[UpdateObjectName]
	@objid int,
	@name varchar(128)
WITH ENCRYPTION
AS
DECLARE @mt int
DECLARE @ViewID int

IF NOT EXISTS (SELECT ObjID FROM dbo.Object WHERE ObjID=@objid AND Status&0x08000000=0)
BEGIN
	RAISERROR('UpdateObjectName: invalid objid %d',18,-1,@objid)
	RETURN -1
END

IF EXISTS (SELECT ObjID
	FROM dbo.Object
	WHERE Name = @name
	AND Status & 0x08000000=0
	AND ObjID IN
	(SELECT DISTINCT ObjID
	FROM dbo.ViewHierarchy (NOLOCK)
	WHERE Status & 0x08000000=0
	AND ParentObjID IN
	(SELECT ParentObjID
	FROM dbo.ViewHierarchy (NOLOCK)
	WHERE ObjID=@objid
	AND Status & 0x08000000=0
	)
	)
	)
BEGIN
	RAISERROR('UpdateObjectName: an object with the same name at the same level as objid %d already exists',18,-1,@objid)
	RETURN -1
END

EXEC master..nq_time @mt output

BEGIN TRANSACTION UpdateObjectName
SAVE TRANSACTION UpdateObjectName
UPDATE dbo.Object
	SET Name = @name
	WHERE ObjID = @objid
IF (@@ERROR <> 0 OR @@ROWCOUNT <> 1)
BEGIN
	ROLLBACK TRANSACTION UpdateObjectName
	COMMIT TRANSACTION UpdateObjectName
	RAISERROR('UpdateObjectName: invalid or failed to update name of objid %d',18,-1,@objid)
	RETURN -1
END


SELECT @ViewID = ViewID FROM dbo.ViewServerObject WHERE SrvObjID = @objid
UPDATE dbo.ViewServerObject SET ModificationTime = @mt WHERE ViewID = @ViewID
IF (@@ERROR <> 0)
BEGIN
  ROLLBACK TRANSACTION UpdateObjectName
  COMMIT TRANSACTION UpdateObjectName
  RAISERROR('UpdateObjectName: invalid or failed to update modification time in viewserverobject %d',18,-1,@objid)
  RETURN -1
END
COMMIT TRANSACTION UpdateObjectName
RETURN 0


GO


