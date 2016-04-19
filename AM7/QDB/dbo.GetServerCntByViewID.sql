IF OBJECT_ID ( 'dbo.GetServerCntByViewID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetServerCntByViewID]
GO




CREATE PROCEDURE [dbo].[GetServerCntByViewID]
	@viewid int,
	@numserver int output
WITH ENCRYPTION
AS
SELECT @numserver=count(distinct SrvObjID) FROM dbo.ViewServerObject (NOLOCK) WHERE ViewID = @viewid
IF (@@ERROR<>0)
BEGIN
  RAISERROR('GetServerCntByViewID: invalid viewid %d',18,-1,@viewid)
  RETURN -1 
END
RETURN 0


GO


