IF OBJECT_ID ( 'dbo.CreateKSBagMember', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateKSBagMember]
GO


CREATE PROCEDURE [dbo].[CreateKSBagMember]
	@ksbagid int,
	@copyumbrellaksid int,
	@newksname varchar (256), 
	@newumbrellaksid int OUT
WITH ENCRYPTION
AS
DECLARE @mt int, @now int, @versid int, @langid int, @copykscomment varchar(255), @rc int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CreateKSBagMember', @pidx output, @stime output

BEGIN TRANSACTION CreateKSBagMember
SAVE TRANSACTION CreateKSBagMember

EXEC master..nq_time @mt output

IF NOT EXISTS (SELECT * FROM dbo.VirtualKS WHERE VirtualKSID = @ksbagid AND (Status & 0x200 = 0x200 OR Status &0x800 = 0x800) )
BEGIN
	ROLLBACK TRANSACTION CreateKSBagMember
	COMMIT TRANSACTION CreateKSBagMember
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKSBagMember: invalid KSBagID %d', 18, -1, @ksbagid)
	RETURN -1
END
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKSBagMember: failed in IF EXISTS (SELECT * FROM dbo.VirtualKS WHERE VirtualKSID = @ksbagid AND ...',
		18, -1)
	RETURN -1
END
Declare @platform int 
SELECT @copykscomment = Comment, @platform = Platform  FROM dbo.VirtualKS WHERE VirtualKSID = @copyumbrellaksid
IF (@@ROWCOUNT<>1 OR @@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CreateKSBagMember
	COMMIT TRANSACTION CreateKSBagMember
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKSBagMember: invalid copyumbrella ksid %d', 18, -1, @copyumbrellaksid)
	RETURN -1
END

EXEC @rc = dbo.CopyKS @copyumbrellaksid, @newksname, @newumbrellaksid OUT, @copykscomment 	
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION CreateKSBagMember
	COMMIT TRANSACTION CreateKSBagMember
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKSBagMember: Copying UmbrellaKSID failed for KSBagID = %d, CopyUmbrellaKSID = %d', 18, -1, @ksbagid, @copyumbrellaksid)
	RETURN -1
END

UPDATE dbo.VirtualKS
	SET ParentVKSID = @ksbagid,
	Status = (Status | 0x400),
	ModificationTime = @mt
	WHERE VirtualKSID = @newumbrellaksid  
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION CreateKSBagMember
	COMMIT TRANSACTION CreateKSBagMember
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKSBagMember: Failed to update ParentVKSID for KSBagID=%d and UmbrellaKSID=%d ', 18, -1, @ksbagid,@newumbrellaksid)
	RETURN -1
END

SELECT @versid = 0, @langid = 0
SELECT @versid = SUM(DISTINCT(C.VersID)), @langid = SUM(DISTINCT(C.LangID)) 
	FROM dbo.VirtualKS A, dbo.KS B, dbo.KSScript C 
	WHERE A.ParentVKSID = @ksbagid AND A.VirtualKSID = B.VirtualKSID AND B.KSID = C.KSID
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION CreateKSBagMember
	COMMIT TRANSACTION CreateKSBagMember
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKSBagMember: Failed to select FROM dbo.VirtualKS A, dbo.KS B, dbo.KSScript C', 18, -1)
	RETURN -1
END



UPDATE dbo.VirtualKS
	SET VersID = @versid,
	LangID = @langid,
	Platform = Case Platform WHEN 0xFFFFFFFF THEN (Platform & @platform) ELSE (Platform | @platform) END,
	ModificationTime = @mt
	WHERE VirtualKSID = @ksbagid  
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION CreateKSBagMember
	COMMIT TRANSACTION CreateKSBagMember
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKSBagMember: Failed to VersID and LangID for ksbag %d ', 18, -1, @ksbagid)
	RETURN -1
END

DELETE dbo.VirtualKS_ObjectType
	WHERE VirtualKSID = @ksbagid
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION CreateKSBagMember
	COMMIT TRANSACTION CreateKSBagMember
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKSBagMember: Failed to delete VirtualKS_ObjectType, KSBag=%d', 18, -1, @ksbagid)
	RETURN -1
END

INSERT	dbo.VirtualKS_ObjectType (VirtualKSID, TypeID)
	SELECT	DISTINCT @ksbagid, A.TypeID  FROM  dbo.VirtualKS_ObjectType A, dbo.VirtualKS B 
	WHERE A.VirtualKSID = B.VirtualKSID AND B.ParentVKSID = @ksbagid
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION CreateKSBagMember
	COMMIT TRANSACTION CreateKSBagMember
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKSBagMember: Failed to recreate VirtualKS_ObjectType entry for KSBag=%d', 18, -1, @ksbagid)
	RETURN -1
END

COMMIT TRANSACTION CreateKSBagMember
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


