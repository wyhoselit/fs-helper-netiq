IF OBJECT_ID ( 'dbo.InsertTmpJobObj', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[InsertTmpJobObj]
GO


CREATE PROCEDURE [dbo].[InsertTmpJobObj]
	@cnt int,
	@objid1 int, @objid2 int, @objid3 int, 
	@objid4 int, @objid5 int, @objid6 int, @objid7 int, @objid8 int, 
	@objid9 int, @objid10 int,
	@objid11 int, @objid12 int, @objid13 int, 
	@objid14 int, @objid15 int, @objid16 int, @objid17 int, @objid18 int, 
	@objid19 int, @objid20 int

WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int, @rc int, @mt int, @ksid int

EXEC master..nq_time @mt out

IF (@cnt>20 OR @cnt<1) RETURN -1

BEGIN TRANSACTION InsertTmpJobObj
SAVE TRANSACTION InsertTmpJobObj
INSERT INTO dbo.tmpJobObj (ObjID, spid, ModificationTime) VALUES (@objid1, @@SPID, @mt)
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION InsertTmpJobObj
	COMMIT TRANSACTION InsertTmpJobObj
	RAISERROR('InsertTmpJobObj: failed to insert tmpJobObject, objid=%d',18,-1,@objid1)
	RETURN -1
END

IF (@cnt > 1)
BEGIN
	INSERT INTO dbo.tmpJobObj (ObjID, spid, ModificationTime) VALUES (@objid2, @@SPID, @mt)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION InsertTmpJobObj
		COMMIT TRANSACTION InsertTmpJobObj
		RAISERROR('InsertTmpJobObj: failed to insert tmpJobObject, objid=%d',18,-1,@objid2)
		RETURN -1
	END
END

IF (@cnt > 2)
BEGIN
	INSERT INTO dbo.tmpJobObj (ObjID, spid, ModificationTime) VALUES (@objid3, @@SPID, @mt)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION InsertTmpJobObj
		COMMIT TRANSACTION InsertTmpJobObj
		RAISERROR('InsertTmpJobObj: failed to insert tmpJobObject, objid=%d',18,-1,@objid3)
		RETURN -1
	END
END

IF (@cnt > 3)
BEGIN
	INSERT INTO dbo.tmpJobObj (ObjID, spid, ModificationTime) VALUES (@objid4, @@SPID, @mt)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION InsertTmpJobObj
		COMMIT TRANSACTION InsertTmpJobObj
		RAISERROR('InsertTmpJobObj: failed to insert tmpJobObject, objid=%d',18,-1,@objid4)
		RETURN -1
	END
END

IF (@cnt > 4)
BEGIN
	INSERT INTO dbo.tmpJobObj (ObjID, spid, ModificationTime) VALUES (@objid5, @@SPID, @mt)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION InsertTmpJobObj
		COMMIT TRANSACTION InsertTmpJobObj
		RAISERROR('InsertTmpJobObj: failed to insert tmpJobObject, objid=%d',18,-1,@objid5)
		RETURN -1
	END
END

IF (@cnt > 5)
BEGIN
	INSERT INTO dbo.tmpJobObj (ObjID, spid, ModificationTime) VALUES (@objid6, @@SPID, @mt)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION InsertTmpJobObj
		COMMIT TRANSACTION InsertTmpJobObj
		RAISERROR('InsertTmpJobObj: failed to insert tmpJobObject, objid=%d',18,-1,@objid6)
		RETURN -1
	END
END

IF (@cnt > 6)
BEGIN
	INSERT INTO dbo.tmpJobObj (ObjID, spid, ModificationTime) VALUES (@objid7, @@SPID, @mt)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION InsertTmpJobObj
		COMMIT TRANSACTION InsertTmpJobObj
		RAISERROR('InsertTmpJobObj: failed to insert tmpJobObject, objid=%d',18,-1,@objid7)
		RETURN -1
	END
END

IF (@cnt > 7)
BEGIN
	INSERT INTO dbo.tmpJobObj (ObjID, spid, ModificationTime) VALUES (@objid8, @@SPID, @mt)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION InsertTmpJobObj
		COMMIT TRANSACTION InsertTmpJobObj
		RAISERROR('InsertTmpJobObj: failed to insert tmpJobObject, objid=%d',18,-1,@objid8)
		RETURN -1
	END
END

IF (@cnt > 8)
BEGIN
	INSERT INTO dbo.tmpJobObj (ObjID, spid, ModificationTime) VALUES (@objid9, @@SPID, @mt)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION InsertTmpJobObj
		COMMIT TRANSACTION InsertTmpJobObj
		RAISERROR('InsertTmpJobObj: failed to insert tmpJobObject, objid=%d',18,-1,@objid9)
		RETURN -1
	END
END

IF (@cnt > 9)
BEGIN
	INSERT INTO dbo.tmpJobObj (ObjID, spid, ModificationTime) VALUES (@objid10, @@SPID, @mt)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION InsertTmpJobObj
		COMMIT TRANSACTION InsertTmpJobObj
		RAISERROR('InsertTmpJobObj: failed to insert tmpJobObject, objid=%d',18,-1,@objid10)
		RETURN -1
	END
END

IF (@cnt > 10)
BEGIN
	INSERT INTO dbo.tmpJobObj (ObjID, spid, ModificationTime) VALUES (@objid11, @@SPID, @mt)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION InsertTmpJobObj

		COMMIT TRANSACTION InsertTmpJobObj
		RAISERROR('InsertTmpJobObj: failed to insert tmpJobObject, objid=%d',18,-1,@objid11)
		RETURN -1
	END
END

IF (@cnt > 11)
BEGIN
	INSERT INTO dbo.tmpJobObj (ObjID, spid, ModificationTime) VALUES (@objid12, @@SPID, @mt)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION InsertTmpJobObj
		COMMIT TRANSACTION InsertTmpJobObj
		RAISERROR('InsertTmpJobObj: failed to insert tmpJobObject, objid=%d',18,-1,@objid12)
		RETURN -1
	END
END

IF (@cnt > 12)
BEGIN
	INSERT INTO dbo.tmpJobObj (ObjID, spid, ModificationTime) VALUES (@objid13, @@SPID, @mt)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION InsertTmpJobObj
		COMMIT TRANSACTION InsertTmpJobObj
		RAISERROR('InsertTmpJobObj: failed to insert tmpJobObject, objid=%d',18,-1,@objid13)
		RETURN -1
	END
END

IF (@cnt > 13)
BEGIN
	INSERT INTO dbo.tmpJobObj (ObjID, spid, ModificationTime) VALUES (@objid14, @@SPID, @mt)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION InsertTmpJobObj
		COMMIT TRANSACTION InsertTmpJobObj
		RAISERROR('InsertTmpJobObj: failed to insert tmpJobObject, objid=%d',18,-1,@objid14)
		RETURN -1
	END
END

IF (@cnt > 14)
BEGIN
	INSERT INTO dbo.tmpJobObj (ObjID, spid, ModificationTime) VALUES (@objid15, @@SPID, @mt)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION InsertTmpJobObj
		COMMIT TRANSACTION InsertTmpJobObj
		RAISERROR('InsertTmpJobObj: failed to insert tmpJobObject, objid=%d',18,-1,@objid15)
		RETURN -1
	END
END

IF (@cnt > 15)
BEGIN
	INSERT INTO dbo.tmpJobObj (ObjID, spid, ModificationTime) VALUES (@objid16, @@SPID, @mt)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION InsertTmpJobObj
		COMMIT TRANSACTION InsertTmpJobObj
		RAISERROR('InsertTmpJobObj: failed to insert tmpJobObject, objid=%d',18,-1,@objid16)
		RETURN -1
	END
END

IF (@cnt > 16)
BEGIN
	INSERT INTO dbo.tmpJobObj (ObjID, spid, ModificationTime) VALUES (@objid17, @@SPID, @mt)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION InsertTmpJobObj
		COMMIT TRANSACTION InsertTmpJobObj
		RAISERROR('InsertTmpJobObj: failed to insert tmpJobObject, objid=%d',18,-1,@objid17)
		RETURN -1
	END
END

IF (@cnt > 17)
BEGIN
	INSERT INTO dbo.tmpJobObj (ObjID, spid, ModificationTime) VALUES (@objid18, @@SPID, @mt)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION InsertTmpJobObj
		COMMIT TRANSACTION InsertTmpJobObj
		RAISERROR('InsertTmpJobObj: failed to insert tmpJobObject, objid=%d',18,-1,@objid18)
		RETURN -1
	END
END

IF (@cnt > 18)
BEGIN
	INSERT INTO dbo.tmpJobObj (ObjID, spid, ModificationTime) VALUES (@objid19, @@SPID, @mt)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION InsertTmpJobObj
		COMMIT TRANSACTION InsertTmpJobObj
		RAISERROR('InsertTmpJobObj: failed to insert tmpJobObject, objid=%d',18,-1,@objid19)
		RETURN -1
	END
END

IF (@cnt > 19)
BEGIN
	INSERT INTO dbo.tmpJobObj (ObjID, spid, ModificationTime) VALUES (@objid20, @@SPID, @mt)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION InsertTmpJobObj
		COMMIT TRANSACTION InsertTmpJobObj
		RAISERROR('InsertTmpJobObj: failed to insert tmpJobObject, objid=%d',18,-1,@objid20)
		RETURN -1
	END
END

COMMIT TRANSACTION InsertTmpJobObj
RETURN 0


GO


