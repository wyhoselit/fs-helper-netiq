IF OBJECT_ID ( 'dbo.CreateKSStringDef', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateKSStringDef]
GO


CREATE PROCEDURE [dbo].[CreateKSStringDef]
	@umbrellaksid int, 
	@versid int,
	@localeid int,
	@ksstringdefxml text,
	@ksstringdefxmlpt int = -1
WITH ENCRYPTION
AS
DECLARE @ksid int, @rc int
DECLARE @stime int, @pidx int

exec master..nqp_sp_try 'CreateKSStringDef', @pidx output, @stime output

SELECT @ksid = KSID FROM dbo.KS WHERE VirtualKSID = @umbrellaksid AND VersID = @versid
IF (@@ROWCOUNT<>1 OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKSStringDef: invalid virtualksid=%d,versid=%d',18,-1,@umbrellaksid,@versid)
	RETURN -1
END

BEGIN TRANSACTION CreateKSStringDef
SAVE TRANSACTION CreateKSStringDef

IF (@ksstringdefxmlpt = -1) 
BEGIN
	EXEC @rc = dbo.CreateTextPt @ksstringdefxml, @ksstringdefxmlpt OUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION CreateKSStringDef
		COMMIT TRANSACTION CreateKSStringDef
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateKSStringDef: CreateTextPt failed, ksid %d, versid %d, localeid %d', 18, -1, @ksid, @versid, @localeid)
		RETURN -1
	END
END


DELETE FROM dbo.KSStringDef WHERE KSID = @ksid AND LocaleID = @localeid 
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CreateKSStringDef
	COMMIT TRANSACTION CreateKSStringDef
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKSStringDef: failed to delete existing KSStringDef with ksid %d, versid %d, localeid %d', 18, -1, @ksid, @versid, @localeid)
	RETURN -1
END		

INSERT dbo.KSStringDef (KSID, LocaleID, KSStringDefXMLPt) VALUES (@ksid, @localeid, @ksstringdefxmlpt)
IF (@@ERROR <>0) 
BEGIN
	ROLLBACK TRANSACTION CreateKSStringDef
	COMMIT TRANSACTION CreateKSStringDef
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKSStringDef: failed to insert KSStringDef with ksid %d, versid %d, localeid %d', 18, -1, @ksid, @versid, @localeid)
	RETURN -1
END

COMMIT TRANSACTION CreateKSStringDef
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


