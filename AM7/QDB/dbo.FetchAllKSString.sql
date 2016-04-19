IF OBJECT_ID ( 'dbo.FetchAllKSString', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchAllKSString]
GO


CREATE PROCEDURE [dbo].[FetchAllKSString] 
	@vksid int,
	@versid int
WITH ENCRYPTION
AS
DECLARE @ksid int
SELECT 	@ksid = KSID FROM dbo.KS WHERE VirtualKSID = @vksid AND VersID = @versid
IF (@@ROWCOUNT <> 1)
BEGIN
  RAISERROR('FetchAllKSString: invalid virtualksid %d, versid %d',18,-1,@vksid,@versid)
  RETURN -1
END

SELECT 	A.LocaleID, KSStringDefXMLPt, ISNULL(DATALENGTH(B.TextField),0)
	FROM 	dbo.KSStringDef A, dbo.TextPt B 
	WHERE	A.KSStringDefXMLPt = B.TextPointerID
	AND	A.KSID = @ksid

RETURN 0


GO


