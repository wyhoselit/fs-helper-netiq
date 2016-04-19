IF OBJECT_ID ( 'dbo.CreateKS_ObjectType', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateKS_ObjectType]
GO


CREATE PROCEDURE [dbo].[CreateKS_ObjectType]
	@umbrellaksid int,
	@versid int,
	@typename varchar(40),
	@status int = 0
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @ksbagid int, @ksid int, @typeid int, @iconid int, @mt int
DECLARE @stime int, @pidx int

exec master..nqp_sp_try 'CreateKS_ObjectType', @pidx output, @stime output

EXEC master..nq_time @mt output

SELECT @typeid = TypeID FROM dbo.ObjectType WHERE Name = @typename
IF (@@ROWCOUNT<>1 OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKS_ObjectType: invalid typename %s', 18, -1, @typename)
	RETURN -1
END

SELECT @ksid = KSID FROM dbo.KS WHERE VirtualKSID = @umbrellaksid AND VersID = @versid
IF (@@ROWCOUNT<>1 OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKS_ObjectType: invalid virtualksid %d, versid %d', 18, -1, @umbrellaksid,@versid)
	RETURN -1
END

BEGIN TRANSACTION CreateKS_ObjectType
SAVE TRANSACTION  CreateKS_ObjectType

DELETE dbo.KS_ObjectType WHERE KSID = @ksid AND TypeID = @typeid  
IF (@@ERROR <>0) 
BEGIN
	ROLLBACK TRANSACTION CreateKS_ObjectType
	COMMIT TRANSACTION  CreateKS_ObjectType
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKS_ObjectType: failed to delete ksid %d, typeid %d', 18, -1, @ksid, @typeid)
	RETURN -1
END

INSERT dbo.KS_ObjectType (KSID, TypeID, Status) VALUES (@ksid, @typeid, @status)
IF (@@ERROR <>0) 
BEGIN
	ROLLBACK TRANSACTION CreateKS_ObjectType
	COMMIT TRANSACTION  CreateKS_ObjectType
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKS_ObjectType: failed to insert ksid %d, typeid %d', 18, -1, @ksid, @typeid)
	RETURN -1
END



SELECT @ksbagid = ParentVKSID, @iconid = IconID FROM dbo.VirtualKS WHERE VirtualKSID = @umbrellaksid
IF (@@ERROR <>0) 
BEGIN
	ROLLBACK TRANSACTION CreateKS_ObjectType
	COMMIT TRANSACTION  CreateKS_ObjectType
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKS_ObjectType: failed select VirtualKS', 18, -1)
	RETURN -1
END
IF NOT EXISTS (SELECT * FROM dbo.VirtualKS_ObjectType WHERE VirtualKSID = @umbrellaksid AND TypeID = @typeid)
BEGIN
	INSERT dbo.VirtualKS_ObjectType (VirtualKSID, TypeID) VALUES (@umbrellaksid, @typeid)
	IF (@@ERROR <>0) 
	BEGIN
		ROLLBACK TRANSACTION CreateKS_ObjectType
		COMMIT TRANSACTION  CreateKS_ObjectType
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateKS_ObjectType: failed to insert umbrellaksid %d, typeid %d', 18, -1, @umbrellaksid, @typeid)
		RETURN -1
	END


	IF (@iconid = 0 OR @iconid IS NULL)
	BEGIN
		UPDATE dbo.VirtualKS
			SET dbo.VirtualKS.IconID = A.IconID,
			dbo.VirtualKS.ModificationTime = @mt
			FROM dbo.ObjectType A
			WHERE A.TypeID = @typeid
			AND dbo.VirtualKS.VirtualKSID = @umbrellaksid
		IF (@@ERROR <>0) 
		BEGIN
			ROLLBACK TRANSACTION CreateKS_ObjectType
			COMMIT TRANSACTION  CreateKS_ObjectType
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateKS_ObjectType: failed to update the iconid for umbrellaksid %d, typeid %d', 18, -1, @umbrellaksid, @typeid)
			RETURN -1
		END
	END
	
END

IF (@ksbagid IS NOT NULL)	
BEGIN
	IF NOT EXISTS (SELECT * FROM dbo.VirtualKS_ObjectType WHERE VirtualKSID = @ksbagid AND TypeID = @typeid)
	BEGIN
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION CreateKS_ObjectType
			COMMIT TRANSACTION  CreateKS_ObjectType
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateKS_ObjectType: failed IF NOT EXISTS (SELECT * FROM dbo.VirtualKS_ObjectType WHERE VirtualKSID = @ksbagid AND TypeID = @typeid), ksbagid %d, typeid %d', 18, -1, @ksbagid, @typeid)
			RETURN -1
		END
		INSERT dbo.VirtualKS_ObjectType (VirtualKSID, TypeID) VALUES (@ksbagid, @typeid)
		IF (@@ERROR <>0) 
		BEGIN
			ROLLBACK TRANSACTION CreateKS_ObjectType
			COMMIT TRANSACTION  CreateKS_ObjectType
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateKS_ObjectType: failed to insert VirtualKS_ObjectType, ksbagid %d, typeid %d', 18, -1, @ksbagid, @typeid)
			RETURN -1
		END
	END
	IF (@@ERROR <>0)
	BEGIN
		ROLLBACK TRANSACTION CreateKS_ObjectType
		COMMIT TRANSACTION  CreateKS_ObjectType
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateKS_ObjectType: failed to SELECT * FROM dbo.VirtualKS_ObjectType WHERE VirtualKSID = %d AND TypeID = %d', 18, -1, @ksbagid, @typeid)
		RETURN -1
	END
END
COMMIT TRANSACTION  CreateKS_ObjectType
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


