IF OBJECT_ID ( 'dbo.CCSMV_FetchServersInServerTree', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CCSMV_FetchServersInServerTree]
GO











CREATE PROCEDURE [dbo].[CCSMV_FetchServersInServerTree]
WITH ENCRYPTION
AS
SET NOCOUNT ON
SELECT SrvObjID FROM dbo.CCSMV_ServerForTree
IF @@ERROR <> 0
BEGIN
	RAISERROR('CCSMV_FetchServersInServerTree: Fail to SELECT SrvObjID FROM dbo.CCSMV_ServerForTree.',
		18,-1)
	RETURN -1
END

RETURN 0


GO


