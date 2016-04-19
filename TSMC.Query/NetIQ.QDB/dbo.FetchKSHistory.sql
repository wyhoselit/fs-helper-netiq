IF OBJECT_ID ( 'dbo.FetchKSHistory', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchKSHistory]
GO


CREATE PROCEDURE [dbo].[FetchKSHistory]
	@umbrellaksid int,
	@versid int
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @ksname varchar(256)

SELECT @ksname = Name 
	FROM dbo.KS 
	WHERE VirtualKSID = @umbrellaksid 
	AND VersID = @versid
IF (@@ROWCOUNT <> 1 OR @@ERROR <> 0)
BEGIN
	RAISERROR('FetchKSHistory: invalid virtualksid %d, versid %d',18,-1,@umbrellaksid,@versid)
	RETURN -1
END

SELECT Name, Operation, dbo.fnLookupUserNameFromSID(UserID), LogTime, VersID, BuildID, SourceID, ISNULL(LogComment,''), ModificationTime
	FROM dbo.KSHistory 
	WHERE Name = @ksname 
	ORDER BY ModificationTime  
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('FetchKSHistory: select from KSHistory failed; virtualksid %d, versid %d',18,-1,@umbrellaksid,@versid)
	RETURN -1
END
RETURN 0


GO


