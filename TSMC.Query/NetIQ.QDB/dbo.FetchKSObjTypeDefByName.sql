IF OBJECT_ID ( 'dbo.FetchKSObjTypeDefByName', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchKSObjTypeDefByName]
GO


CREATE PROCEDURE [dbo].[FetchKSObjTypeDefByName]
	@ksname varchar(256),
	@versid int
WITH ENCRYPTION
AS
DECLARE @ksid int
SELECT 	@ksid=KSID 
	FROM    dbo.KS 
	WHERE	Name = @ksname 
	AND	VersID = @versid
IF (@@ROWCOUNT <> 1)
BEGIN
	RAISERROR('FetchKSObjTypeDefByName: Invalid KS name %s and versid %d', @ksname, @versid, 18, -1)
	RETURN -1
END
SELECT B.Status, A.Name
	FROM dbo.ObjectType A, dbo.KS_ObjectType B
	WHERE B.KSID = @ksid AND A.TypeID = B.TypeID
RETURN 0


GO


