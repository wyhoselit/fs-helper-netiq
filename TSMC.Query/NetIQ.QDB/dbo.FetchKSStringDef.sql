IF OBJECT_ID ( 'dbo.FetchKSStringDef', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchKSStringDef]
GO


CREATE PROCEDURE [dbo].[FetchKSStringDef]
	@umbrellaksid int,
	@versid int,
	@localeid int,
	@ksstringxmlpt int OUTPUT,
	@string_cnt int output
WITH ENCRYPTION
AS 
DECLARE @ksid int

SELECT @ksid = KSID
	FROM dbo.KS
	WHERE VirtualKSID = @umbrellaksid
	AND VersID = @versid
IF (@@ROWCOUNT <> 1)
BEGIN
  RAISERROR('FetchKSStringDef: invalid virtualksid %d, versid %d',18,-1,@umbrellaksid,@versid)
  RETURN -1
END

SELECT @ksstringxmlpt = A.KSStringDefXMLPt,
		@string_cnt = ISNULL(DATALENGTH(B.TextField),0) 
	FROM dbo.KSStringDef A, dbo.TextPt B 
	WHERE A.KSID = @ksid
	AND A.KSStringDefXMLPt = B.TextPointerID
	AND A.LocaleID = @localeid
IF (@@ROWCOUNT <> 1)
BEGIN
  RAISERROR('FetchKSStringDef: invalid ksid %d, localeid %d',18,-1,@ksid,@localeid)
  RETURN -1
END

RETURN 0



GO


