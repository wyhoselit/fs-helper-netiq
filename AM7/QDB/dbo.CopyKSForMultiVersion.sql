IF OBJECT_ID ( 'dbo.CopyKSForMultiVersion', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CopyKSForMultiVersion]
GO


CREATE PROCEDURE [dbo].[CopyKSForMultiVersion]  
	@ksname VARCHAR(256)
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE	@newumbrellaksid INTEGER
DECLARE	@newkscomment VARCHAR(255)
DECLARE @copyumbrellaksname varchar(256), @ksscriptptid int, @copyksid int, @newksid int, @rc int, @copyumbrellaksid int
DECLARE @versid int, @langid int, @ksid int, @localeid int, @ksstringdefxmlpt int, @copyksstringdefxmlpt int
DECLARE	@ksdatasourcexmlpt int,	@ksparameterxmlpt int, @ksschedulexmlpt int, @ksactionxmlpt int, @ksadvancedxmlpt int
DECLARE @comment varchar(255), @iconid int, @sourceid int, @buildid varchar(20), @logcomment varchar(255), @status int, @platform int, @desc varchar(255), @help varchar(255)
DECLARE @mt int, @now int, @sum1 int, @sum2 int, @virtualksid int, @delim varchar(10), @pathdelim varchar(10)
DECLARE @stime int, @pidx int
DECLARE @newversid int

exec master..nqp_sp_try 'CopyKSForMultiVersion', @pidx output, @stime output

SELECT @iconid = IconID, @copyumbrellaksid = VirtualKSID
	FROM dbo.VirtualKS 
	WHERE Name = @ksname 
	AND Status & 0x100 = 0x100
IF (@@ROWCOUNT<>1 OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CopyKSForMultiVersion: Already has more than one version for the KS %s', 18, -1, @ksname)
	RETURN 0
END
CREATE TABLE #tmp2 (CopyKSID int, CopyKSStringDefXMLPt int, VersID int, LocaleID int, NewKSID int NULL)
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CopyKSForMultiVersion: failed to create #tmp2, KS %s', 18, -1, @ksname)
	RETURN -1
END

EXEC master..nq_now @now out
EXEC master..nq_time @mt out

BEGIN TRANSACTION CopyKSForMultiVersion
SAVE TRANSACTION CopyKSForMultiVersion

SELECT @logcomment = 'Created a multiversioned copy of ' + @copyumbrellaksname

SELECT 	@copyksid = KSID, @ksdatasourcexmlpt = KSDataSourceXMLPt, @ksparameterxmlpt = KSParameterXMLPt, 
	@ksschedulexmlpt = KSScheduleXMLPt, @ksactionxmlpt = KSActionXMLPt, @ksadvancedxmlpt = KSAdvancedXMLPt,
	@comment = Comment, @sourceid = SourceID, @buildid = BuildID, @status = Status, @platform = Platform, 
	@versid = VersID, @langid = LangID, @help = Help, @delim = Delimiter, @pathdelim = PathDelimiter ,
	@desc = Description
	FROM dbo.KS WHERE Name = @ksname 
IF (@@ROWCOUNT <> 1 OR @@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CopyKSForMultiVersion
	COMMIT TRANSACTION CopyKSForMultiVersion
	exec master..nqp_sp_error @pidx
	RAISERROR('CopyKSForMultiVersion: failed to  KS %s', 18, -1, @ksname)
	RETURN -1
END

EXEC @rc = dbo.CreateTextPtID @ksdatasourcexmlpt, @ksdatasourcexmlpt OUT
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION CopyKSForMultiVersion
	COMMIT TRANSACTION CopyKSForMultiVersion
	exec master..nqp_sp_error @pidx
	RAISERROR('CopyKSForMultiVersion: failed to CreateTextPtID for ksdata, KS %s', 18, -1, @ksname)
	RETURN -1
END

EXEC @rc = dbo.CreateTextPtID @ksparameterxmlpt, @ksparameterxmlpt OUT
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION CopyKSForMultiVersion
	COMMIT TRANSACTION CopyKSForMultiVersion
	exec master..nqp_sp_error @pidx
	RAISERROR('CopyKSForMultiVersion: failed to CreateTextPtID for ksparameter, KS %s', 18, -1, @ksname)
	RETURN -1
END

EXEC @rc = dbo.CreateTextPtID @ksschedulexmlpt, @ksschedulexmlpt OUT
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION CopyKSForMultiVersion
	COMMIT TRANSACTION CopyKSForMultiVersion
	exec master..nqp_sp_error @pidx
	RAISERROR('CopyKSForMultiVersion: failed to CreateTextPtID for ksschedule, KS %s', 18, -1, @ksname)
	RETURN -1
END

EXEC @rc = dbo.CreateTextPtID @ksactionxmlpt, @ksactionxmlpt OUT
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION CopyKSForMultiVersion
	COMMIT TRANSACTION CopyKSForMultiVersion
	exec master..nqp_sp_error @pidx
	RAISERROR('CopyKSForMultiVersion: failed to CreateTextPtID for ksaction, KS %s', 18, -1, @ksname)
	RETURN -1
END

EXEC @rc = dbo.CreateTextPtID @ksadvancedxmlpt, @ksadvancedxmlpt OUT
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION CopyKSForMultiVersion
	COMMIT TRANSACTION CopyKSForMultiVersion
	exec master..nqp_sp_error @pidx
	RAISERROR('CopyKSForMultiVersion: failed to CreateTextPtID for ksadvanced, KS %s', 18, -1, @ksname)
	RETURN -1
END


IF (@versid = 1)
	SET @newversid = 2
ELSE IF (@versid = 2)
BEGIN
	IF (@status & 0x00100000 = 0) 
		SET @newversid = 1
	ELSE 
		SET @newversid = 4
END
ELSE IF (@versid = 4)  
BEGIN
	IF (@status & 0x00100000 = 0) 	
		SET @newversid = 2
	ELSE				
		SET @newversid = 8
END
ELSE IF (@versid = 8)
BEGIN
	SET @newversid = 4
END
ELSE
BEGIN
	ROLLBACK TRANSACTION CopyKSForMultiVersion
	COMMIT TRANSACTION CopyKSForMultiVersion
	exec master..nqp_sp_error @pidx
	RAISERROR('CopyKSForMultiVersion: illegal VersID %d for KS %s', 18, -1, @versid, @ksname)
	RETURN -1
END

EXEC @rc = dbo.CreateKS @ksname, @newversid, @status, @platform, @newkscomment, @iconid, @sourceid, @buildid, @logcomment, 
	@newkscomment , @help, @delim, @pathdelim, NULL , NULL , NULL , NULL , NULL,
	@newumbrellaksid OUT, 
	@ksdatasourcexmlpt, @ksparameterxmlpt, @ksschedulexmlpt, @ksactionxmlpt, @ksadvancedxmlpt
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION CopyKSForMultiVersion
	COMMIT TRANSACTION CopyKSForMultiVersion
	exec master..nqp_sp_error @pidx
	RAISERROR('CopyKSForMultiVersion: failed to CreateKS, KS %s', 18, -1, @ksname)
	RETURN -1
END

SELECT @newksid = KSID FROM dbo.KS WHERE VirtualKSID = @newumbrellaksid AND VersID = @newversid
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CopyKSForMultiVersion
	COMMIT TRANSACTION CopyKSForMultiVersion
	exec master..nqp_sp_error @pidx
	RAISERROR('CopyKSForMultiVersion: failed to select KS', 18, -1)
	RETURN -1
END

UPDATE dbo.KS
	SET OriginKSName = @ksname,
	ModificationTime = @mt
	WHERE KSID = @newksid 
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CopyKSForMultiVersion
	COMMIT TRANSACTION CopyKSForMultiVersion
	exec master..nqp_sp_error @pidx
	RAISERROR('CopyKSForMultiVersion: failed to update KS %s', 18, -1, @ksname)
	RETURN -1
END

DECLARE ksscript_cursor CURSOR FOR SELECT VersID, LangID, KSScriptXMLPt 
	FROM dbo.KSScript WHERE KSID = @copyksid AND VersID = @versid
OPEN ksscript_cursor
IF (@@ERROR <> 0)
BEGIN
	DEALLOCATE ksscript_cursor
	ROLLBACK TRANSACTION CopyKSForMultiVersion
	COMMIT TRANSACTION CopyKSForMultiVersion
	exec master..nqp_sp_error @pidx
	RAISERROR('CopyKSForMultiVersion: failed to ksscript_cursor', 18, -1)
	RETURN -1
END
FETCH NEXT FROM ksscript_cursor INTO @versid, @langid, @ksscriptptid
WHILE (@@FETCH_STATUS = 0) 
BEGIN
	EXEC @rc = dbo.CreateTextPtID @ksscriptptid, @ksscriptptid OUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		DEALLOCATE ksscript_cursor
		ROLLBACK TRANSACTION CopyKSForMultiVersion
		COMMIT TRANSACTION CopyKSForMultiVersion
		exec master..nqp_sp_error @pidx
		RAISERROR('CopyKSForMultiVersion: CreateTextPtID failed, KS %s', 18, -1, @ksname)
		RETURN -1
	END
	
	EXEC @rc = dbo.CreateKSScript @newumbrellaksid, @newversid, @langid, NULL, @ksscriptptid
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		DEALLOCATE ksscript_cursor
		ROLLBACK TRANSACTION CopyKSForMultiVersion
		COMMIT TRANSACTION CopyKSForMultiVersion
		exec master..nqp_sp_error @pidx
		RAISERROR('CopyKSForMultiVersion: CreateKSScript failed, KS %s', 18, -1, @ksname)
		RETURN -1
	END

	FETCH NEXT FROM ksscript_cursor INTO @versid, @langid, @ksscriptptid
END
DEALLOCATE ksscript_cursor



INSERT dbo.KS_ObjectType (KSID, TypeID, Status) 
	SELECT DISTINCT @newksid, TypeID, Status
	FROM dbo.KS_ObjectType 
	WHERE KSID = @copyksid
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CopyKSForMultiVersion
	COMMIT TRANSACTION CopyKSForMultiVersion
	exec master..nqp_sp_error @pidx
	RAISERROR('CopyKSForMultiVersion: failed to insert KS_ObjectType, KS %s', 18, -1, @ksname)
	RETURN -1
END

SELECT @virtualksid = VirtualKSID FROM dbo.VirtualKS WHERE Name = @ksname
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CopyKSForMultiVersion
	COMMIT TRANSACTION CopyKSForMultiVersion
	exec master..nqp_sp_error @pidx
	RAISERROR('CopyKSForMultiVersion: failed to select VirtualKS', 18, -1)
	RETURN -1
END
DELETE	dbo.VirtualKS_ObjectType WHERE VirtualKSID = @virtualksid 
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CopyKSForMultiVersion
	COMMIT TRANSACTION CopyKSForMultiVersion
	exec master..nqp_sp_error @pidx
	RAISERROR('CopyKSForMultiVersion: failed to delete KS_ObjectType, KS %s', 18, -1, @ksname)
	RETURN -1
END

INSERT dbo.VirtualKS_ObjectType (VirtualKSID, TypeID) 
	SELECT DISTINCT @virtualksid, B.TypeID FROM dbo.KS A, dbo.KS_ObjectType B
	WHERE A.KSID = B.KSID 
	AND A.VirtualKSID = @virtualksid
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CopyKSForMultiVersion
	COMMIT TRANSACTION CopyKSForMultiVersion
	exec master..nqp_sp_error @pidx
	RAISERROR('CopyKSForMultiVersion: failed to insert KS_ObjectType, KS %s', 18, -1, @ksname)
	RETURN -1
END

INSERT #tmp2 (CopyKSID, CopyKSStringDefXMLPt, LocaleID, VersID)
	SELECT A.KSID, A.KSStringDefXMLPt, A.LocaleID, B.VersID 
	FROM dbo.KSStringDef A, dbo.KS B 
	WHERE A.KSID = B.KSID 
	AND B.Name = @ksname
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CopyKSForMultiVersion
	COMMIT TRANSACTION CopyKSForMultiVersion
	exec master..nqp_sp_error @pidx
	RAISERROR('CopyKSForMultiVersion: failed to INSERT #tmp2', 18, -1)
	RETURN -1
END

UPDATE #tmp2 SET NewKSID = B.KSID FROM #tmp2 A, dbo.KS B WHERE B.Name = @ksname AND A.VersID = B.VersID
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CopyKSForMultiVersion
	COMMIT TRANSACTION CopyKSForMultiVersion
	exec master..nqp_sp_error @pidx
	RAISERROR('CopyKSForMultiVersion: failed to UPDATE #tmp2', 18, -1)
	RETURN -1
END

DECLARE ksstring_cursor CURSOR FOR
	SELECT NewKSID, VersID, LocaleID, CopyKSStringDefXMLPt FROM #tmp2
OPEN ksstring_cursor
FETCH NEXT FROM ksstring_cursor INTO @newksid, @versid, @localeid, @copyksstringdefxmlpt
WHILE (@@FETCH_STATUS = 0)
BEGIN
	IF NOT EXISTS (SELECT * FROM dbo.KSStringDef WHERE KSID = @newksid AND LocaleID = @localeid)
	BEGIN
		IF (@@ERROR <> 0)
		BEGIN
			DEALLOCATE ksstring_cursor
			ROLLBACK TRANSACTION CopyKSForMultiVersion
			COMMIT TRANSACTION CopyKSForMultiVersion
			exec master..nqp_sp_error @pidx
			RAISERROR('CopyKSForMultiVersion: failed: IF NOT EXISTS (SELECT * FROM dbo.KSStringDef WHERE KSID = @newksid AND LocaleID = @localeid), newksid = %d, localeid = %d', 18, -1, @newksid, @localeid)
			RETURN -1
		END
		
		EXEC @rc = dbo.CreateTextPtID @copyksstringdefxmlpt, @ksstringdefxmlpt OUT
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			DEALLOCATE ksstring_cursor
			ROLLBACK TRANSACTION CopyKSForMultiVersion
			COMMIT TRANSACTION CopyKSForMultiVersion
			exec master..nqp_sp_error @pidx
			RAISERROR('CopyKSForMultiVersion: CreateTextPtID failed, KS %s', 18, -1, @ksname)
			RETURN -1
		END
		INSERT dbo.KSStringDef (KSID, LocaleID, KSStringDefXMLPt)
			VALUES(@newksid, @localeid, @ksstringdefxmlpt)
		IF (@@ERROR <> 0)
		BEGIN
			DEALLOCATE ksstring_cursor
			ROLLBACK TRANSACTION CopyKSForMultiVersion
			COMMIT TRANSACTION CopyKSForMultiVersion
			exec master..nqp_sp_error @pidx
			RAISERROR('CopyKSForMultiVersion: failed to insert KSStringDef, KS %s', 18, -1, @ksname)
			RETURN -1
		END
	END
	IF (@@ERROR <> 0)
	BEGIN
		DEALLOCATE ksstring_cursor
		ROLLBACK TRANSACTION CopyKSForMultiVersion
		COMMIT TRANSACTION CopyKSForMultiVersion
		exec master..nqp_sp_error @pidx
		RAISERROR('CopyKSForMultiVersion: failed: IF NOT EXISTS (SELECT * FROM dbo.KSStringDef WHERE KSID = @newksid AND LocaleID = @localeid), newksid = %d, localeid = %d', 18, -1, @newksid, @localeid)
		RETURN -1
	END
	FETCH NEXT FROM ksstring_cursor INTO @newksid, @versid, @localeid, @copyksstringdefxmlpt
END
DEALLOCATE ksstring_cursor 

COMMIT TRANSACTION CopyKSForMultiVersion
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


