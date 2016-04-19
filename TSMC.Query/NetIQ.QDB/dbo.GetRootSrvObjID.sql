IF OBJECT_ID ( 'dbo.GetRootSrvObjID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetRootSrvObjID]
GO


CREATE PROCEDURE [dbo].[GetRootSrvObjID]
	@objid int,
	@rootsrvobjid int output
WITH ENCRYPTION
AS
SELECT @rootsrvobjid = RootSrvObjID FROM dbo.Object (NOLOCK) WHERE ObjID = @objid AND Status&0x08000000=0
IF (@@ROWCOUNT <> 1)
BEGIN
	RAISERROR('GetRootSrvObjID: invalid objid %d',18,-1,@objid)
	RETURN -1
END
RETURN 0


GO


