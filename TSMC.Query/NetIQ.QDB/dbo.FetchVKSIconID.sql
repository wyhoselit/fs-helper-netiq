IF OBJECT_ID ( 'dbo.FetchVKSIconID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchVKSIconID]
GO


CREATE PROCEDURE [dbo].[FetchVKSIconID]
	@vksid int,
	@iconid int OUTPUT
WITH ENCRYPTION
AS
SELECT @iconid = IconID FROM dbo.VirtualKS WHERE VirtualKSID = @vksid
IF (@@ROWCOUNT<>1)
BEGIN
	RAISERROR('FetchVKSIconID: invalid virtualksid %d',18,-1,@vksid)
	RETURN -1
END

RETURN 0


GO


