IF OBJECT_ID ( 'dbo.Up_UpdateKSinKSG', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Up_UpdateKSinKSG]
GO


CREATE Procedure [dbo].[Up_UpdateKSinKSG]
      @ksid       int,
      @paramxmltxt text
WITH ENCRYPTION
As

Declare @pidx       int, @stime  int
Declare @rc         int 
Declare @paramxmlpt int
Declare @ksname_o   varchar(256)
Declare @buildid    varchar(20)
Declare @xmlpt      int
Declare @mt         int
DECLARE @versid	    int

Exec master..nqp_sp_try 'Up_UpdateKSinKSG', @pidx output, @stime output

EXEC @rc = dbo.ifadmin
IF (@@error<>0)
BEGIN
    RAISERROR('Up_UpdateKSinKSG: ifadmin returns error',18,-1)
    Exec master..nqp_sp_error @pidx
    RETURN -1
END
IF (@rc = 0)
BEGIN
    RAISERROR('Up_UpdateKSinKSG: non-admin user cannot perform job upgrade.',18,-1)
    Exec master..nqp_sp_error @pidx
    RETURN -1
END
IF (@paramxmltxt IS NULL)
BEGIN
    RAISERROR('Up_UpdateKSinKSG: @paramxmltxt cannot be NULL.',18,-1)
    Exec master..nqp_sp_error @pidx
    RETURN -1
END

Select @xmlpt = KSParameterXMLPt , @versid = VersID
       From dbo.KS 
       Where KSID = @ksid

IF (@@rowcount <> 1 Or @@error <> 0 Or @xmlpt IS NULL)
BEGIN
    RAISERROR('Up_UpdateKSinKSG: ksid %d is not found or not unique.',18,-1,@ksid)
    Exec master..nqp_sp_error @pidx
    RETURN -1
END

EXEC master..nq_time @mt output
BEGIN TRANSACTION Up_UpdateKSinKSG
SAVE  TRANSACTION Up_UpdateKSinKSG

EXEC   @rc = dbo.CreateTextPt @paramxmltxt, @paramxmlpt output
IF (@@error <> 0 Or @rc <> 0 Or @rc IS NULL or @paramxmlpt IS NULL)
BEGIN
    RAISERROR('Up_UpdateKSinKSG: CreateTextPt failed. ksid %d',18,-1, @ksid)
    Exec master..nqp_sp_error @pidx
    ROLLBACK TRANSACTION Up_UpdateKSinKSG
    COMMIT TRANSACTION Up_UpdateKSinKSG
    RETURN -1
END

Select @ksname_o = Name 
       From dbo.KS 
       Where KSID = @ksid
SELECT @ksname_o = [Proper KS Name] FROM dbo.vwVirtualKSReconciled where Name = @ksname_o

Select @buildid  = BuildID From dbo.KS Where Name = @ksname_o and VersID = @versid

IF (@buildid IS NULL or @@rowcount <> 1)
BEGIN
    RAISERROR('Up_UpdateKSinKSG: @buildid is NULL. ksname %s',18,-1, @ksname_o)
    Exec master..nqp_sp_error @pidx
    ROLLBACK TRANSACTION Up_UpdateKSinKSG
    COMMIT TRANSACTION Up_UpdateKSinKSG
    RETURN -1
END

Update dbo.KS
       Set KSParameterXMLPt = @paramxmlpt,
       BuildID = @buildid,
       ModificationTime = @mt
       Where KSID = @ksid

IF (@@error <> 0)
BEGIN
    RAISERROR('Up_UpdateKSinKSG:update paramxmlpt in KS failed. ksid %d',18,-1, @ksid)
    Exec master..nqp_sp_error @pidx
    ROLLBACK TRANSACTION Up_UpdateKSinKSG
    COMMIT   TRANSACTION Up_UpdateKSinKSG
    RETURN -1
END

IF NOT EXISTS(Select * From dbo.KS Where KSParameterXMLPt = @xmlpt)
BEGIN
    Delete dbo.TextPt Where TextPointerID = @xmlpt
    IF (@@error <> 0)
    BEGIN
	    RAISERROR('Up_UpdateKSinKSG: Delete dbo.TextPt (KSParameterXMLPt) failed %d',18,-1, @xmlpt)
	    Exec master..nqp_sp_error @pidx
	    ROLLBACK TRANSACTION Up_UpdateKSinKSG
	    COMMIT TRANSACTION Up_UpdateKSinKSG
	    RETURN -1
    END
END


Declare @ksscriptxmlpt int
Declare @newtxtpointer int

Select @ksscriptxmlpt = KSScriptXMLPt 
       From dbo.KSScript 
       Where Name = @ksname_o 
       and VersID = @versid

exec @rc=dbo.CopyTextPt @ksscriptxmlpt, @newtxtpointer output

IF (@@error <> 0 or @rc <> 0 or @rc IS NULL or @newtxtpointer IS NULL)
BEGIN
    RAISERROR('Up_UpdateKSinKSG:update CopyTextPt (ksscriptxmlp) failed. %s',18,-1,@ksname_o)
    Exec master..nqp_sp_error @pidx
    ROLLBACK TRANSACTION Up_UpdateKSinKSG
    COMMIT   TRANSACTION Up_UpdateKSinKSG
    RETURN -1
END
Select @xmlpt = KSScriptXMLPt
       From dbo.KSScript
       Where KSID = @ksid
Update dbo.KSScript 
       Set KSScriptXMLPt = @newtxtpointer
       Where KSID = @ksid
IF (@@error <> 0)
BEGIN
    RAISERROR('Up_UpdateKSinKSG:update @ksscriptxmlpt in KSScript failed. ksid %s',18,-1, @ksid)
    Exec master..nqp_sp_error @pidx
    ROLLBACK TRANSACTION Up_UpdateKSinKSG
    COMMIT   TRANSACTION Up_UpdateKSinKSG
    RETURN -1
END

IF NOT EXISTS(Select * From dbo.KSScript Where KSScriptXMLPt = @xmlpt)
BEGIN
    Delete dbo.TextPt Where TextPointerID = @xmlpt
    IF (@@error <> 0)
    BEGIN
	    RAISERROR('Up_UpdateKSinKSG: Delete dbo.TextPt (KSScriptXMLPt) failed %d',18,-1, @xmlpt)
	    Exec master..nqp_sp_error @pidx
	    ROLLBACK TRANSACTION Up_UpdateKSinKSG
	    COMMIT TRANSACTION Up_UpdateKSinKSG
	    RETURN -1
    END
END

DECLARE @newVersID int, @newLangID int
SELECT @ksname_o = Name, @newVersID = VersID, @newLangID = LangID
       FROM dbo.KS (NOLOCK)
       WHERE KSID = @ksid

UPDATE dbo.Job
	SET VersID = @newVersID,
	    LangID = @newLangID,
	    BuildID = '4.00'
	WHERE KSName = @ksname_o		
	AND Status&0x48000000 = 0x40000000	
	AND VersID < @newVersID			
IF (@@error <> 0)
BEGIN
	RAISERROR('Up_UpdateKSinKSG: updating old MP jobs (versid = 1) failed',18,-1)
	Exec master..nqp_sp_error @pidx
	ROLLBACK TRANSACTION Up_UpdateKSinKSG
	COMMIT TRANSACTION Up_UpdateKSinKSG
	RETURN -1
END

Exec master..nqp_sp_done @pidx, @stime
COMMIT TRANSACTION Up_UpdateKSinKSG

RETURN 0


GO


