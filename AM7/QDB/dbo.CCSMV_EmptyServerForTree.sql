IF OBJECT_ID ( 'dbo.CCSMV_EmptyServerForTree', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CCSMV_EmptyServerForTree]
GO








CREATE PROCEDURE [dbo].[CCSMV_EmptyServerForTree]
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CCSMV_EmptyServerForTree: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CCSMV_EmptyServerForTree', @pidx output, @stime output

DELETE FROM dbo.CCSMV_ServerForTree
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CCSMV_EmptyServerForTree: Fail to DELETE FROM dbo.CCSMV_ServerForTree.',
		18,-1)
	exec master..nqp_sp_error @pidx
	RETURN -1
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


