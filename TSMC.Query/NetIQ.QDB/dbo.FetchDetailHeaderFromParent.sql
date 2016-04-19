IF OBJECT_ID ( 'dbo.FetchDetailHeaderFromParent', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchDetailHeaderFromParent]
GO




CREATE PROCEDURE [dbo].[FetchDetailHeaderFromParent]
	@type_id int
WITH ENCRYPTION
AS
DECLARE @objid int
DECLARE @parentobjid int
DECLARE @parenttypeid int
DECLARE @header1 varchar(20)
DECLARE @string1 varchar(128)

IF (@type_id IS NULL)
BEGIN
	RAISERROR('FetchObjectTypeByComponent: @type_id should not be NULL',18,-1)
	RETURN -1
END

IF NOT EXISTS (SELECT 1
		FROM dbo.Object WHERE TypeID = @type_id AND Status &0x08000000 = 0)
BEGIN
	RAISERROR('FetchObjectTypeByComponent: No object with @type_id %d is discovered yet',18,-1,@type_id)
	RETURN -5
END

SELECT @objid=ObjID FROM dbo.Object WHERE TypeID = @type_id AND Status &0x08000000 = 0
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('FetchObjectTypeByComponent: failed SELECT @parentobjid= ...',18,-1,@type_id, @header1)
	RETURN -2
END

SELECT @parentobjid= ParentObjID FROM dbo.ViewHierarchy WHERE ObjID = @objid AND ViewID = 0 AND Status &0x08000000 = 0
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('FetchObjectTypeByComponent: failed SELECT @parentobjid',18,-1,@type_id, @header1)
	RETURN -2
END

SELECT @header1 = Header1 FROM dbo.ObjectType WHERE TypeID = @type_id
IF (@header1 IS NOT NULL OR @@ERROR <> 0)
BEGIN
	RAISERROR('FetchObjectTypeByComponent: Header1 of @type_id %d is NOT NULL: %s ',18,-1,@type_id, @header1)
	RETURN -2
END

SELECT @string1 = String1 FROM dbo.Object WHERE ObjID = @objid AND Status &0x08000000 = 0
IF (@string1 IS NULL OR @@ERROR <> 0)
BEGIN
	RAISERROR('FetchObjectTypeByComponent: String1 of object %d is NULL: %s ',18,-1,@objid)
	RETURN -4
END

IF (@parentobjid IS NULL)
BEGIN
	RAISERROR('FetchObjectTypeByComponent: @parentobjid of objid %d is not supposed to be NULL',18,-1, @objid)
	RETURN -1
END

SELECT @parenttypeid = TypeID FROM dbo.Object WHERE ObjID = @parentobjid AND Status &0x08000000 = 0
IF (@parenttypeid IS NULL OR @@ERROR <> 0)
BEGIN
	RAISERROR('FetchObjectTypeByComponent: Cannot get parent type id for @parentobjid %d',18,-1, @parentobjid)
	RETURN -1
END

SELECT @header1 = Header1 FROM dbo.ObjectType WHERE TypeID = @parenttypeid
IF (@header1 IS NULL)
BEGIN
	RAISERROR('FetchObjectTypeByComponent: Header1 of @parenttypeid %d is not supposed to be NULL',
		18,-1,@parenttypeid)
	RETURN -3
END

SELECT @string1 = String1 FROM dbo.Object WHERE ObjID = @parentobjid AND Status &0x08000000 = 0
IF (@string1 IS NOT NULL OR @@ERROR <> 0)
BEGIN
	RAISERROR('FetchObjectTypeByComponent: String1 of parent object %d is NOT NULL: %s ',18,-1,@objid, @string1)
	RETURN -4
END

SELECT Header1,Header2,Header3,Header4,Header5,Header6,Header7,Header8
	FROM dbo.ObjectType
	WHERE TypeID=@parenttypeid
IF (@@ROWCOUNT<>1 OR @@ERROR <> 0)
BEGIN
    RAISERROR('FetchObjectTypeByComponent: Expect exactly one row in ObjectType with TypeID %s',18,-1,@parenttypeid)
    RETURN -1
END

RETURN 0


GO


