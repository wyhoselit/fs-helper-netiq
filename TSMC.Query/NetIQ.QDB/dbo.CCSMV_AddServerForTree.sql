IF OBJECT_ID ( 'dbo.CCSMV_AddServerForTree', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CCSMV_AddServerForTree]
GO


CREATE PROCEDURE [dbo].[CCSMV_AddServerForTree] @srvobjid int
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CCSMV_AddServerForTree: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @mt int, @stime int, @pidx int
EXEC master..nq_time @mt output
exec master..nqp_sp_try 'CCSMV_AddServerForTree', @pidx output, @stime output
DECLARE @rc int
SET @rc = 0

IF (@srvobjid IS NULL)
BEGIN
	RAISERROR('CCSMV_AddServerForTree: @srvobjid should not be NULL.',
		18,-1)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

IF NOT EXISTS (SELECT 1 FROM dbo.Object WHERE ObjID = @srvobjid AND Status & 0x08000000 = 0)
BEGIN
	RAISERROR('CCSMV_AddServerForTree: ObjID(@srvobjid) does not exist.',
		18,-1, @srvobjid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

IF NOT EXISTS (SELECT 1 FROM dbo.CCSMV_ServerForTree (NOLOCK) WHERE SrvObjID = @srvobjid) 
BEGIN
	INSERT INTO dbo.CCSMV_ServerForTree (SrvObjID,InsertionTime,ReservedInteger1,ReservedString1)
		VALUES (@srvobjid, @mt, NULL, NULL)
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CCSMV_AddServerForTree: Fail to INSERT INTO dbo.CCSMV_ServerForTree for @srvobjid(%d).',
			18,-1, @srvobjid)
		SET @rc = -1
		GOTO ERROROUT
	END
END
ELSE
BEGIN
	SET @rc = 1
	GOTO OKOUT
END

OKOUT:
exec master..nqp_sp_done @pidx, @stime
RETURN @rc 

ERROROUT:
exec master..nqp_sp_error @pidx
RETURN @rc


GO


