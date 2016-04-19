IF OBJECT_ID ( 'dbo.FetchKSScript', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchKSScript]
GO


CREATE PROCEDURE [dbo].[FetchKSScript]  
	@umbrellaksid int,
	@versid int,
	@langid int,
	@ksscriptpt int OUT,
	@ksscriptlength int out
WITH ENCRYPTION
AS 
DECLARE @ksid int

SELECT @ksid = KSID
	FROM dbo.KS
	WHERE VirtualKSID = @umbrellaksid
	AND VersID = @versid
IF (@@ROWCOUNT <> 1)
BEGIN
  RAISERROR('FetchKSScript: invalid virtualksid %d, versid %d',18,-1,@umbrellaksid,@versid)
  RETURN -1
END

SELECT 	@ksscriptpt = KSScriptXMLPt
	FROM dbo.KSScript
	WHERE KSID = @ksid 
		AND VersID = @versid
		AND LangID = @langid
IF (@@ROWCOUNT <> 1)
BEGIN
  RAISERROR('FetchKSScript: invalid ksid %d, versid %d, langid %d',18,-1,@umbrellaksid,@versid,@langid)
  RETURN -1
END

SELECT @ksscriptlength = ISNULL(DATALENGTH(TextField),0)
	FROM dbo.TextPt
	WHERE TextPointerID = @ksscriptpt
IF (@@ROWCOUNT <> 1)
BEGIN
  RAISERROR('FetchKSScript: invalid textpointerid %d. ksid %d, versid %d, langid %d',18,-1,@ksscriptpt,@umbrellaksid,@versid,@langid)
  RETURN -1
END

RETURN 0


GO


