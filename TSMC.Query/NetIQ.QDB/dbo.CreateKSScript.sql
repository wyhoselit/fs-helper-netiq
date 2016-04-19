IF OBJECT_ID ( 'dbo.CreateKSScript', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateKSScript]
GO


CREATE PROCEDURE [dbo].[CreateKSScript]
	@umbrellaksid int,		
	@versid int ,
	@langid int ,
	@ksscriptxml text ,
	@ksscriptptid int = -1
WITH ENCRYPTION
AS


DECLARE @counter int, @ksscriptptdelete int, @ksid int, @ksbagid int, @ksname varchar(256)
DECLARE @mt int, @now int, @rc int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CreateKSScript', @pidx output, @stime output
EXEC master..nq_time @mt out
EXEC master..nq_now @now out

SELECT @ksid = KSID, @ksname = Name FROM dbo.KS WHERE VirtualKSID = @umbrellaksid AND VersID = @versid
IF (@@ROWCOUNT<>1 OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKSScript: invalid virtualksid=%d, versid=%d',18,-1,@umbrellaksid,@versid)
	RETURN -1
END

BEGIN TRANSACTION CreateKSScript
SAVE TRANSACTION  CreateKSScript

DELETE dbo.KSScript WHERE Name = @ksname and VersID = @versid AND LangID = @langid AND KSID = @ksid
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CreateKSScript
	COMMIT TRANSACTION CreateKSScript
	RAISERROR('CreateKSScript: failed to delete existing KSScript with ksid %d, langid %d, versid %d', 18, -1, @ksid, @langid, @versid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END
	
IF (@ksscriptptid = -1) 
BEGIN
	EXEC @rc = dbo.CreateTextPt @ksscriptxml, @ksscriptptid OUT  
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION CreateKSScript
		COMMIT TRANSACTION CreateKSScript
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateKSScript: CreateTextPt failed, ksid %d, langid %d, versid %d', 18, -1, @ksid, @langid, @versid)
		RETURN -1
	END
END

INSERT 	dbo.KSScript (KSID, VersID, LangID, Name, CreateUserID, CreateTime, KSScriptXMLPt)
	VALUES (@ksid, @versid, @langid, @ksname, SUSER_SID(), @now, @ksscriptptid)
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CreateKSScript
	COMMIT TRANSACTION CreateKSScript
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKSScript: failed to insert existing KSScript with ksid %d, langid %d, versid %d', 18, -1, @ksid, @langid, @versid)
	RETURN -1
END		


UPDATE dbo.KS
	SET VersID = ISNULL(VersID,0) | @versid,
	LangID = ISNULL(LangID,0) | @langid,
	ModificationTime = @mt
	WHERE KSID = @ksid 
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CreateKSScript
	COMMIT TRANSACTION CreateKSScript
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKSScript: failed to update instantiated KS with verslang mask: ksid %d, langid %d, versid %d', 18, -1, @ksid, @langid, @versid)
	RETURN -1
END



SELECT @ksbagid = ParentVKSID FROM dbo.VirtualKS WHERE VirtualKSID = @umbrellaksid 
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION CreateKSScript
	COMMIT TRANSACTION CreateKSScript
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKSScript: failed to select dbo.VirtualKS', 18, -1)
	RETURN -1
END

UPDATE dbo.VirtualKS		
	SET VersID = ISNULL(VersID,0) | @versid,
	LangID = ISNULL(LangID,0) | @langid,
	ModificationTime = @mt
	WHERE VirtualKSID = @umbrellaksid
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION CreateKSScript
	COMMIT TRANSACTION CreateKSScript
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKSScript: failed to update VirtualKS, ksid %d, langid %d, versid %d', 18, -1, @ksid, @langid, @versid)
	RETURN -1
END

IF (@ksbagid IS NOT NULL)
BEGIN
	UPDATE dbo.VirtualKS	
		SET VersID = VersID | @versid,
		LangID = LangID | @langid,
		ModificationTime = @mt
		WHERE VirtualKSID = @ksbagid
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION CreateKSScript
		COMMIT TRANSACTION CreateKSScript
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateKSScript: failed to update VirtualKS for umbrella KS, ksid %d, langid %d, versid %d', 18, -1, @ksid, @langid, @versid)
		RETURN -1
	END
END

COMMIT TRANSACTION CreateKSScript
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


