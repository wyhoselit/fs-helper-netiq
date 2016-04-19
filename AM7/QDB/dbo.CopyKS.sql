IF OBJECT_ID ( 'dbo.CopyKS', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CopyKS]
GO


CREATE PROCEDURE [dbo].[CopyKS]  
	@copyumbrellaksid INTEGER,
	@newksname VARCHAR(256),
	@newumbrellaksid INTEGER OUTPUT,
	@newkscomment VARCHAR(255)
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @copyumbrellaksname varchar(256), @ksscriptptid int, @copyksid int, @newksid int, @rc int  
DECLARE @versid int, @langid int, @ksid int, @localeid int, @ksstringdefxmlpt int, @copyksstringdefxmlpt int
DECLARE	@ksdatasourcexmlpt int,	@ksparameterxmlpt int, @ksschedulexmlpt int, @ksactionxmlpt int, @ksadvancedxmlpt int
DECLARE @comment varchar(255), @iconid int, @sourceid int, @buildid varchar(20), @logcomment varchar(255), @status int, @platform int, @desc varchar(255), @help varchar(255)
DECLARE @mt int, @now int, @sum1 int, @sum2 int, @virtualksid int, @delim varchar(10), @pathdelim varchar(10)
DECLARE @stime int, @pidx int,@ksgname varchar(256),@ksbagid int,@nindex int

exec master..nqp_sp_try 'CopyKS', @pidx output, @stime output

SELECT @iconid = IconID, @copyumbrellaksname = Name FROM dbo.VirtualKS WHERE VirtualKSID = @copyumbrellaksid AND Status & 0x100 = 0x100
IF (@@ROWCOUNT<>1 OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CopyKS: invalid VirtualKSID = %d', 18, -1, @copyumbrellaksid)
	RETURN -1
END

CREATE TABLE #tmp1 (NewKSName varchar(256) NULL, OldKSID int NULL, NewKSID int NULL, VersID int NULL)  
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CopyKS: failed to create #tmp1, VirtualKSID=%d', 18, -1, @copyumbrellaksid)
	RETURN -1
END

EXEC master..nq_now @now out
EXEC master..nq_time @mt out

BEGIN TRANSACTION CopyKS
SAVE TRANSACTION CopyKS

SELECT @logcomment = 'Created a copy of ' + @copyumbrellaksname
DECLARE ks_cursor CURSOR FOR 
	SELECT 	KSID, KSDataSourceXMLPt, KSParameterXMLPt, 
	KSScheduleXMLPt, KSActionXMLPt, KSAdvancedXMLPt,
	Comment, SourceID, BuildID, Status, Platform, VersID, LangID, Help, Delimiter, PathDelimiter ,
	Description
	FROM dbo.KS WHERE Name = @copyumbrellaksname ORDER BY VersID, LangID
OPEN ks_cursor 
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CopyKS
	COMMIT TRANSACTION CopyKS
	DEALLOCATE ks_cursor
	exec master..nqp_sp_error @pidx
	RAISERROR('CopyKS: failed to open cursor, VirtualKSID=%d', 18, -1, @copyumbrellaksid)
	RETURN -1
END
FETCH NEXT FROM ks_cursor INTO @copyksid, @ksdatasourcexmlpt, @ksparameterxmlpt, 
		@ksschedulexmlpt, @ksactionxmlpt, @ksadvancedxmlpt, @comment, @sourceid, @buildid, 
		@status, @platform, @versid, @langid, @help, @delim, @pathdelim ,
		@desc
WHILE (@@FETCH_STATUS = 0)
BEGIN
	EXEC @rc = dbo.CreateTextPtID @ksdatasourcexmlpt, @ksdatasourcexmlpt OUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		DEALLOCATE ks_cursor
		ROLLBACK TRANSACTION CopyKS
		COMMIT TRANSACTION CopyKS
		exec master..nqp_sp_error @pidx
		RAISERROR('CopyKS: failed to CreateTextPtID for ksdata, VirtualKSID=%d', 18, -1, @copyumbrellaksid)
		RETURN -1
	END

	EXEC @rc = dbo.CreateTextPtID @ksparameterxmlpt, @ksparameterxmlpt OUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		DEALLOCATE ks_cursor
		ROLLBACK TRANSACTION CopyKS
		COMMIT TRANSACTION CopyKS
		exec master..nqp_sp_error @pidx
		RAISERROR('CopyKS: failed to CreateTextPtID for ksparameter, VirtualKSID=%d', 18, -1, @copyumbrellaksid)
		RETURN -1
	END

	EXEC @rc = dbo.CreateTextPtID @ksschedulexmlpt, @ksschedulexmlpt OUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		DEALLOCATE ks_cursor
		ROLLBACK TRANSACTION CopyKS
		COMMIT TRANSACTION CopyKS
		exec master..nqp_sp_error @pidx
		RAISERROR('CopyKS: failed to CreateTextPtID for ksschedule, VirtualKSID=%d', 18, -1, @copyumbrellaksid)
		RETURN -1
	END

	EXEC @rc = dbo.CreateTextPtID @ksactionxmlpt, @ksactionxmlpt OUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		DEALLOCATE ks_cursor
		ROLLBACK TRANSACTION CopyKS
		COMMIT TRANSACTION CopyKS
		exec master..nqp_sp_error @pidx
		RAISERROR('CopyKS: failed to CreateTextPtID for ksaction, VirtualKSID=%d', 18, -1, @copyumbrellaksid)
		RETURN -1
	END

	EXEC @rc = dbo.CreateTextPtID @ksadvancedxmlpt, @ksadvancedxmlpt OUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		DEALLOCATE ks_cursor
		ROLLBACK TRANSACTION CopyKS
		COMMIT TRANSACTION CopyKS
		exec master..nqp_sp_error @pidx
		RAISERROR('CopyKS: failed to CreateTextPtID for ksadvanced, VirtualKSID=%d', 18, -1, @copyumbrellaksid)
		RETURN -1
	END

	EXEC @rc = dbo.CreateKS @newksname, @versid, @status , @platform, @newkscomment, @iconid, @sourceid, @buildid, @logcomment, 
		@newkscomment , @help, @delim, @pathdelim, NULL , NULL , NULL , NULL , NULL,
		@newumbrellaksid OUT, 
		@ksdatasourcexmlpt, @ksparameterxmlpt, @ksschedulexmlpt, @ksactionxmlpt, @ksadvancedxmlpt
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		DEALLOCATE ks_cursor
		ROLLBACK TRANSACTION CopyKS
		COMMIT TRANSACTION CopyKS
		exec master..nqp_sp_error @pidx
		RAISERROR('CopyKS: failed to CreateKS, VirtualKSID=%d', 18, -1, @copyumbrellaksid)
		RETURN -1
	END

	SELECT @newksid = KSID FROM dbo.KS WHERE VirtualKSID = @newumbrellaksid AND VersID = @versid
	
	
	
	
	
	SELECT @nindex = CHARINDEX(':',@newksname,0)
	IF (@nindex > 0)
	BEGIN
		SELECT @ksbagid = CONVERT(int,LEFT(@newksname,@nindex-1))
		SELECT @ksgname = Name FROM dbo.VirtualKS WHERE VirtualKSID = @ksbagid
		IF (@@ERROR <> 0)
		BEGIN
			DEALLOCATE ks_cursor
			ROLLBACK TRANSACTION CopyKS
			COMMIT TRANSACTION CopyKS
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateKSBagMember: Failed to get name for KSBag=%d', 18, -1, @ksbagid)
			RETURN -1
		END
	END
	ELSE
		SELECT @ksgname = NULL
		
	
	IF (EXISTS(SELECT 1 FROM dbo.ParameterOverrides WHERE entityid = @copyksid AND
					entitytype = dbo.MPex_fnGetEntityType(N'Ks') AND versid = @versid))
	BEGIN
		INSERT dbo.ParameterOverrides (entityid,versid,entitytype,actionkp,
				ksname,propname,proptype,objid,status,valuestamp,
				parentjobid,paramindex,ksgname)
			SELECT @newksid as 'entityid',@versid,entitytype
				,'',@newksname,propname,proptype,null as 'objid',
				status,null as 'valuestamp',null as 'parentjobid',
				paramindex,@ksgname as ksgname
			FROM dbo.ParameterOverrides  
			WHERE entityid = @copyksid AND 
				entitytype = dbo.MPex_fnGetEntityType(N'Ks') AND versid = @versid
				AND (status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED') = 0)
		IF (@@ERROR <> 0)
		BEGIN
			DEALLOCATE ks_cursor
			ROLLBACK TRANSACTION CopyKS
			COMMIT TRANSACTION CopyKS
			exec master..nqp_sp_error @pidx
			RAISERROR('CopyKS: Failed to create overrides for copy ks ksid=%d', 18, -1, @copyumbrellaksid)
			RETURN -1
		END
	END
	
	UPDATE dbo.KS
		SET OriginKSName = @copyumbrellaksname,
		ModificationTime = @mt
		WHERE KSID = @newksid 
	IF (@@ERROR <> 0)
	BEGIN
		DEALLOCATE ks_cursor
		ROLLBACK TRANSACTION CopyKS
		COMMIT TRANSACTION CopyKS
		exec master..nqp_sp_error @pidx
		RAISERROR('CopyKS: failed to update KS, VirtualKSID=%d', 18, -1, @newksid)
		RETURN -1
	END

	DECLARE ksscript_cursor CURSOR FOR SELECT VersID, LangID, KSScriptXMLPt 
		FROM dbo.KSScript WHERE KSID = @copyksid AND VersID = @versid

	OPEN ksscript_cursor
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION CopyKS
		COMMIT TRANSACTION CopyKS
		DEALLOCATE ksscript_cursor
		DEALLOCATE ks_cursor
		exec master..nqp_sp_error @pidx
		RAISERROR('CopyKS: failed to open cursor ksscript_cursor', 18, -1)
		RETURN -1
	END
	FETCH NEXT FROM ksscript_cursor INTO @versid, @langid, @ksscriptptid
	WHILE (@@FETCH_STATUS = 0) 
	BEGIN
		EXEC @rc = dbo.CreateTextPtID @ksscriptptid, @ksscriptptid OUT
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			DEALLOCATE ksscript_cursor
			DEALLOCATE ks_cursor
			ROLLBACK TRANSACTION CopyKS
			COMMIT TRANSACTION CopyKS
			exec master..nqp_sp_error @pidx
			RAISERROR('CopyKS: CreateTextPtID failed, VirtualKSID=%d', 18, -1, @newumbrellaksid)
			RETURN -1
		END

		EXEC @rc = dbo.CreateKSScript @newumbrellaksid, @versid, @langid, NULL, @ksscriptptid
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			DEALLOCATE ksscript_cursor
			DEALLOCATE ks_cursor
			ROLLBACK TRANSACTION CopyKS
			COMMIT TRANSACTION CopyKS
			exec master..nqp_sp_error @pidx
			RAISERROR('CopyKS: CreateKSScript failed, VirtualKSID=%d', 18, -1, @newumbrellaksid)
			RETURN -1
		END

		FETCH NEXT FROM ksscript_cursor INTO @versid, @langid, @ksscriptptid
	END
	DEALLOCATE ksscript_cursor

	FETCH NEXT FROM ks_cursor INTO @copyksid, @ksdatasourcexmlpt, @ksparameterxmlpt, 
		@ksschedulexmlpt, @ksactionxmlpt, @ksadvancedxmlpt, @comment, @sourceid, @buildid, 
		@status, @platform, @versid, @langid, @help, @delim, @pathdelim,
		@desc
END
DEALLOCATE ks_cursor



INSERT #tmp1 (NewKSName, OldKSID, VersID)
	SELECT DISTINCT @newksname, KSID, VersID FROM dbo.KS WHERE Name = @copyumbrellaksname
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CopyKS
	COMMIT TRANSACTION CopyKS
	exec master..nqp_sp_error @pidx
	RAISERROR('CopyKS: failed to insert #tmp1', 18, -1)
	RETURN -1
END
UPDATE #tmp1
	SET NewKSID = B.KSID FROM #tmp1 A, dbo.KS B WHERE A.NewKSName = B.Name AND A.VersID = B.VersID
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CopyKS
	COMMIT TRANSACTION CopyKS
	exec master..nqp_sp_error @pidx
	RAISERROR('CopyKS: failed to update #tmp1', 18, -1)
	RETURN -1
END
INSERT dbo.KS_ObjectType (KSID, TypeID, Status) 
	SELECT DISTINCT B.NewKSID, A.TypeID, A.Status
	FROM dbo.KS_ObjectType A, #tmp1 B WHERE A.KSID = B.OldKSID
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CopyKS
	COMMIT TRANSACTION CopyKS
	exec master..nqp_sp_error @pidx
	RAISERROR('CopyKS: failed to insert KS_ObjectType, VirtualKSID=%d', 18, -1, @copyumbrellaksid)
	RETURN -1
END

SELECT @virtualksid = VirtualKSID FROM dbo.VirtualKS WHERE Name = @newksname
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CopyKS
	COMMIT TRANSACTION CopyKS
	exec master..nqp_sp_error @pidx
	RAISERROR('CopyKS: failed to select VirtualKS', 18, -1)
	RETURN -1
END
DELETE	dbo.VirtualKS_ObjectType WHERE VirtualKSID = @virtualksid 
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CopyKS
	COMMIT TRANSACTION CopyKS
	exec master..nqp_sp_error @pidx
	RAISERROR('CopyKS: failed to delete KS_ObjectType, VirtualKSID=%d', 18, -1, @copyumbrellaksid)
	RETURN -1
END

INSERT dbo.VirtualKS_ObjectType (VirtualKSID, TypeID) 
	SELECT DISTINCT @virtualksid, B.TypeID FROM dbo.KS A, dbo.KS_ObjectType B
	WHERE	A.KSID = B.KSID AND A.VirtualKSID = @virtualksid
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CopyKS
	COMMIT TRANSACTION CopyKS
	exec master..nqp_sp_error @pidx
	RAISERROR('CopyKS: failed to insert KS_ObjectType, VirtualKSID=%d', 18, -1, @virtualksid)
	RETURN -1
END

CREATE TABLE #tmp2 (CopyKSID int, CopyKSStringDefXMLPt int, VersID int, LocaleID int, NewKSID int NULL)

INSERT #tmp2 (CopyKSID, CopyKSStringDefXMLPt, LocaleID, VersID)
	SELECT	A.KSID, A.KSStringDefXMLPt, A.LocaleID, B.VersID FROM dbo.KSStringDef A, dbo.KS B WHERE A.KSID = B.KSID AND B.Name = @copyumbrellaksname
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CopyKS
	COMMIT TRANSACTION CopyKS
	exec master..nqp_sp_error @pidx
	RAISERROR('CopyKS: failed to insert #tmp2', 18, -1)
	RETURN -1
END
UPDATE #tmp2 SET NewKSID = B.KSID FROM #tmp2 A, dbo.KS B WHERE B.Name = @newksname AND A.VersID = B.VersID
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CopyKS
	COMMIT TRANSACTION CopyKS
	exec master..nqp_sp_error @pidx
	RAISERROR('CopyKS: failed to update #tmp2', 18, -1)
	RETURN -1
END
DECLARE ksstring_cursor CURSOR FOR
	SELECT NewKSID, VersID, LocaleID, CopyKSStringDefXMLPt FROM #tmp2
OPEN ksstring_cursor
FETCH NEXT FROM ksstring_cursor INTO @newksid, @versid, @localeid, @copyksstringdefxmlpt
WHILE (@@FETCH_STATUS = 0)
BEGIN
	EXEC @rc = dbo.CreateTextPtID @copyksstringdefxmlpt, @ksstringdefxmlpt OUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		DEALLOCATE ksstring_cursor
		ROLLBACK TRANSACTION CopyKS
		COMMIT TRANSACTION CopyKS
		exec master..nqp_sp_error @pidx
		RAISERROR('CopyKS: CreateTextPtID failed, VirtualKSID=%d', 18, -1, @newksid)
		RETURN -1
	END

	INSERT dbo.KSStringDef (KSID, LocaleID, KSStringDefXMLPt)
		VALUES(@newksid, @localeid, @ksstringdefxmlpt)
	IF (@@ERROR <> 0)
	BEGIN
		DEALLOCATE ksstring_cursor
		ROLLBACK TRANSACTION CopyKS
		COMMIT TRANSACTION CopyKS
		exec master..nqp_sp_error @pidx
		RAISERROR('CopyKS: failed to insert KSStringDef, VirtualKSID=%d', 18, -1, @newksid)
		RETURN -1
	END

	FETCH NEXT FROM ksstring_cursor INTO @newksid, @versid, @localeid, @copyksstringdefxmlpt
END
DEALLOCATE ksstring_cursor 

COMMIT TRANSACTION CopyKS
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


