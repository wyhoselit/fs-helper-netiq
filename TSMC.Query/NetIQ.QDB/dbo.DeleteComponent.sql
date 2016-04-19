IF OBJECT_ID ( 'dbo.DeleteComponent', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteComponent]
GO


CREATE PROCEDURE [dbo].[DeleteComponent]
	@componentid int
WITH ENCRYPTION
AS
IF (@componentid=0)
BEGIN
	RAISERROR('DeleteComponent: deleting ComponentID 0 is not allowed',18,-1)
	RETURN -1
END
DECLARE @componentname varchar(255)
IF EXISTS (SELECT * FROM dbo.Component WHERE ComponentID=@componentid) 
BEGIN
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('DeleteComponent: failed in IF EXISTS (SELECT * FROM dbo.Component...', 18, -1) 
		RETURN -1
	END

	IF EXISTS (SELECT ObjID FROM dbo.Object O,dbo.ObjectType T WHERE T.ComponentID=@componentid AND T.TypeID=O.TypeID)
	BEGIN
		IF (@@ERROR<>0)
		BEGIN
			RAISERROR('DeleteComponent: failed in IF EXISTS (SELECT ObjID FROM dbo.Object...', 18, -1) 
			RETURN -1
		END
		SELECT @componentname=Name FROM dbo.Component WHERE ComponentID=@componentid
		RAISERROR('DeleteComponent: remove machines with objects in %s view first',18,-1,@componentname) 
		RETURN -1027
	END
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('DeleteComponent: failed in IF EXISTS (SELECT ObjID FROM dbo.Object...', 18, -1) 
		RETURN -1
	END

	IF EXISTS (SELECT VirtualKSID FROM dbo.VirtualKS_ObjectType K,dbo.ObjectType T WHERE T.ComponentID=@componentid AND T.TypeID=K.TypeID)
	BEGIN 
		IF (@@ERROR<>0)
		BEGIN
			RAISERROR('DeleteComponent: failed in IF EXISTS (SELECT VirtualKSID FROM dbo.VirtualKS_ObjectType...', 18, -1) 
			RETURN -1
		END

		SELECT @componentname=Name FROM dbo.Component WHERE ComponentID=@componentid
		RAISERROR('DeleteComponent: remove KSs with types %s first',18,-1,@componentname)
		RETURN -1026
	END
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('DeleteComponent: failed in IF EXISTS (SELECT VirtualKSID FROM dbo.VirtualKS_ObjectType...', 18, -1) 
		RETURN -1
	END

	BEGIN TRANSACTION DeleteComponent
	SAVE TRANSACTION DeleteComponent
	DELETE dbo.ObjectType WHERE ComponentID=@componentid
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION DeleteComponent
		COMMIT TRANSACTION DeleteComponent
		RAISERROR('DeleteComponent: failed to delete ObjectType for ComponentID %d',18,-1,@componentid)
		RETURN -1 
	END 
	DELETE dbo.Component WHERE ComponentID=@componentid
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION DeleteComponent
		COMMIT TRANSACTION DeleteComponent
		RAISERROR('DeleteComponent: failed to delete Component for ComponentID %d',18,-1,@componentid)
		RETURN -1
	END 
	COMMIT TRANSACTION DeleteComponent
END
ELSE
BEGIN
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('DeleteComponent: failed in IF EXISTS (SELECT * FROM dbo.Component...', 18, -1) 
		RETURN -1
	END

	RAISERROR('DeleteComponent: invalid ComponentID %d',18,-1,@componentid)
	RETURN -1
END


GO


