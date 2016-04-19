IF OBJECT_ID ( 'dbo.GetVKSIconID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetVKSIconID]
GO


CREATE PROCEDURE [dbo].[GetVKSIconID]
	@vksid int,
	@iconid int out
WITH ENCRYPTION
AS
SELECT @iconid = IconID 
 FROM dbo.VirtualKS 
  WHERE VirtualKSID = @vksid
IF (@@ROWCOUNT<>1 OR @@ERROR <> 0)
BEGIN
  RAISERROR('GetVKSIconID: invalid vksid %d',18,-1,@vksid)
  RETURN -1
END
RETURN 0


GO


