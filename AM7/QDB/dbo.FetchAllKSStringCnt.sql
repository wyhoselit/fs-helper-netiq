IF OBJECT_ID ( 'dbo.FetchAllKSStringCnt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchAllKSStringCnt]
GO


CREATE PROCEDURE [dbo].[FetchAllKSStringCnt]
	@vksid int,
	@versid int
WITH ENCRYPTION
AS
DECLARE @ksid int, @rc int
SELECT 	@ksid = KSID
	FROM dbo.KS
	WHERE VirtualKSID = @vksid
	AND VersID = @versid
IF (@@ROWCOUNT <> 1)
BEGIN
  RAISERROR('FetchAllKSStringCnt: invalid virtualksid %d, versid %d',18,-1,@vksid,@versid)
  RETURN -1
END

SELECT 	@rc = COUNT(A.LocaleID)
	FROM 	dbo.KSStringDef A, dbo.TextPt B 
	WHERE	A.KSStringDefXMLPt = B.TextPointerID
	AND	A.KSID = @ksid

RETURN @rc


GO


