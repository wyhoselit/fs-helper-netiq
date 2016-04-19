IF OBJECT_ID ( 'dbo.FetchAllKSObjType', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchAllKSObjType]
GO


CREATE PROCEDURE [dbo].[FetchAllKSObjType]
	@vksid int,
	@versid int
WITH ENCRYPTION
AS
DECLARE @ksid int
SELECT @ksid = KSID FROM dbo.KS WHERE VirtualKSID = @vksid AND VersID = @versid
IF (@@ROWCOUNT <> 1)
BEGIN
  RAISERROR('FetchAllKSObjType: invalid virtualksid %d, versid %d',18,-1,@vksid,@versid)
  RETURN -1
END

SELECT B.Status, A.Name
	FROM dbo.ObjectType A, dbo.KS_ObjectType B
	WHERE B.KSID = @ksid AND A.TypeID = B.TypeID

RETURN 0


GO


