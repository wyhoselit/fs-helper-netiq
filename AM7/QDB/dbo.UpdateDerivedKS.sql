IF OBJECT_ID ( 'dbo.UpdateDerivedKS', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateDerivedKS]
GO


CREATE PROCEDURE [dbo].[UpdateDerivedKS]  
	@updateumbrellaksid int, 
	@newumbrellaksid int, 
	@scriptonly int = 1  
WITH ENCRYPTION
AS  




DECLARE @updateksname varchar(256), @updateksid int, @newksname varchar(256)
DECLARE @versid int, @langid int, @newksscriptid int, @newksscriptpt int, @updateksscriptpt int
DECLARE @ksbagid int, @rc int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'UpdateDerivedKS', @pidx output, @stime output

BEGIN TRANSACTION UpdateDerivedKS
SAVE TRANSACTION UpdateDerivedKS

SELECT @ksbagid = ParentVKSID, @updateksname = Name FROM dbo.VirtualKS WHERE VirtualKSID = @updateumbrellaksid
IF (@@ROWCOUNT<>1 OR @@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION UpdateDerivedKS
	COMMIT TRANSACTION UpdateDerivedKS
	exec master..nqp_sp_error @pidx
	RAISERROR('UpdateDerivedKS: invalid destination ksid %d',18,-1,@updateumbrellaksid)
	RETURN -1
END

SELECT @newksname = Name FROM dbo.VirtualKS WHERE VirtualKSID = @newumbrellaksid
IF (@@ROWCOUNT<>1 OR @@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION UpdateDerivedKS
	COMMIT TRANSACTION UpdateDerivedKS
	exec master..nqp_sp_error @pidx
	RAISERROR('UpdateDerivedKS: invalid source ksid %d',18,-1,@newumbrellaksid)
	RETURN -1
END

IF (@scriptonly = 0) 
BEGIN
	IF (@ksbagid IS NULL)
	BEGIN
		ROLLBACK TRANSACTION UpdateDerivedKS
		COMMIT TRANSACTION UpdateDerivedKS
		exec master..nqp_sp_error @pidx
		RAISERROR('UpdateDerivedKS: null ksbagid',18,-1)
		RETURN -1
	END

	EXEC @rc = dbo.DeleteKS @updateumbrellaksid  
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION UpdateDerivedKS
		COMMIT TRANSACTION UpdateDerivedKS
		exec master..nqp_sp_error @pidx
		RAISERROR('UpdateDerivedKS: failed to delete Old UmbrellaKS %s',18,-1,@updateksname)
		RETURN -1
	END

	EXEC @rc = dbo.CreateKSBagMember @ksbagid, @newumbrellaksid, @updateksname , 
		@updateumbrellaksid OUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION UpdateDerivedKS
		COMMIT TRANSACTION UpdateDerivedKS
		exec master..nqp_sp_error @pidx
		RAISERROR('UpdateDerivedKS: failed to create new KSBagMember %s',18,-1,@updateksname)
		RETURN -1
	END

	COMMIT TRANSACTION UpdateDerivedKS
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
END



DELETE dbo.KSScript FROM dbo.KSScript A, dbo.KS B WHERE A.KSID = B.KSID and B.VirtualKSID = @updateumbrellaksid
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION UpdateDerivedKS
	COMMIT TRANSACTION UpdateDerivedKS
	exec master..nqp_sp_error @pidx
	RAISERROR('UpdateDerivedKS: failed to delete KSScript %s',18,-1,@updateksname)
	RETURN -1
END

CREATE TABLE #tmp1 (NewKSScriptPT int NULL, VersID int NULL, LangID int NULL, UpdateKSID int NULL)
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION UpdateDerivedKS
	COMMIT TRANSACTION UpdateDerivedKS
	exec master..nqp_sp_error @pidx
	RAISERROR('UpdateDerivedKS: failed to create #tmp1, %s',18,-1,@updateksname)
	RETURN -1
END

INSERT 	#tmp1 (NewKSScriptPT, VersID, LangID)	
	SELECT DISTINCT A.KSScriptXMLPt, A.VersID, A.LangID FROM dbo.KSScript A, dbo.KS B 
	WHERE A.KSID = B.KSID AND B.VirtualKSID = @newumbrellaksid
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION UpdateDerivedKS
	COMMIT TRANSACTION UpdateDerivedKS
	exec master..nqp_sp_error @pidx
	RAISERROR('UpdateDerivedKS: failed to insert #tmp1, %s',18,-1,@updateksname)
	RETURN -1
END

UPDATE #tmp1 SET UpdateKSID = B.KSID FROM #tmp1 A, dbo.KS B WHERE B.VirtualKSID = @updateumbrellaksid AND B.VersID = A.VersID
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION UpdateDerivedKS
	COMMIT TRANSACTION UpdateDerivedKS
	exec master..nqp_sp_error @pidx
	RAISERROR('UpdateDerivedKS: failed to update #tmp1, %s',18,-1,@updateksname)
	RETURN -1
END



DECLARE ksscript_cursor CURSOR FOR SELECT NewKSScriptPT, VersID, LangID, UpdateKSID FROM #tmp1 WHERE UpdateKSID IS NOT NULL
OPEN ksscript_cursor 
FETCH NEXT FROM ksscript_cursor INTO @newksscriptpt, @versid, @langid, @updateksid
WHILE (@@FETCH_STATUS = 0)
BEGIN
	EXEC @rc = dbo.CreateTextPtID @newksscriptpt, @updateksscriptpt OUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		DEALLOCATE ksscript_cursor 
		ROLLBACK TRANSACTION UpdateDerivedKS
		COMMIT TRANSACTION UpdateDerivedKS
		exec master..nqp_sp_error @pidx
		RAISERROR('UpdateDerivedKS: CreateTextPtID failed, %s',18,-1,@updateksname)
		RETURN -1
	END

	EXEC @rc = dbo.CreateKSScript @updateumbrellaksid, @versid, @langid, NULL, @updateksscriptpt
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		DEALLOCATE ksscript_cursor 
		ROLLBACK TRANSACTION UpdateDerivedKS
		COMMIT TRANSACTION UpdateDerivedKS
		exec master..nqp_sp_error @pidx
		RAISERROR('UpdateDerivedKS: CreateKSScript failed, %s',18,-1,@updateksname)
		RETURN -1
	END

	FETCH NEXT FROM ksscript_cursor INTO @newksscriptpt, @versid, @langid
END
DEALLOCATE ksscript_cursor 






COMMIT TRANSACTION UpdateDerivedKS
exec master..nqp_sp_done @pidx, @stime
RETURN 0



GO


