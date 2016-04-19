IF OBJECT_ID ( 'dbo.CCSMV_DeleteServerForTree', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CCSMV_DeleteServerForTree]
GO


CREATE PROCEDURE [dbo].[CCSMV_DeleteServerForTree] @srvobjid int
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CCSMV_DeleteServerForTree: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CCSMV_DeleteServerForTree', @pidx output, @stime output
DECLARE @rc int
SET @rc = 0

IF NOT EXISTS (SELECT 1 FROM dbo.CCSMV_ServerForTree (NOLOCK) WHERE SrvObjID = @srvobjid) 
BEGIN
	RAISERROR('CCSMV_DeleteServerForTree: Fail to find in dbo.CCSMV_ServerForTree  @srvobjid(%d).',
		10,-1, @srvobjid)
	SET @rc = 1
END
ELSE
BEGIN
	DELETE dbo.CCSMV_ServerForTree WHERE SrvObjID = @srvobjid
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CCSMV_DeleteServerForTree: Fail to DELETE dbo.CCSMV_ServerForTree with @srvobjid(%d).',
			18,-1, @srvobjid)
		SET @rc = -1
		GOTO ERROROUT
	END
END

exec master..nqp_sp_done @pidx, @stime
RETURN @rc 

ERROROUT:
exec master..nqp_sp_error @pidx
RETURN @rc


GO


