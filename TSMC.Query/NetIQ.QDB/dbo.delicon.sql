IF OBJECT_ID ( 'dbo.delicon', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[delicon]
GO


CREATE PROCEDURE [dbo].[delicon]
	@iconid int
WITH ENCRYPTION
AS
DELETE dbo.icon
  WHERE iconid=@iconid
IF (@@ROWCOUNT<>1 OR @@ERROR<>0)
BEGIN
  RAISERROR('delicon: invalid iconid %d',18,-1,@iconid)
  RETURN -1
END
RETURN 0


GO


