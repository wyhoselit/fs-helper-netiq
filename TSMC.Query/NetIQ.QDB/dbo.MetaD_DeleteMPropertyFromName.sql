IF OBJECT_ID ( 'dbo.MetaD_DeleteMPropertyFromName', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[MetaD_DeleteMPropertyFromName]
GO


CREATE PROCEDURE dbo.MetaD_DeleteMPropertyFromName @propname nvarchar(40),
						@propentity nvarchar(100),@force int = 0
WITH ENCRYPTION
AS
BEGIN
DECLARE @stime int, @pidx int
DECLARE @propid uniqueidentifier
DECLARE @nRet int
SET NOCOUNT ON

	EXEC master..nqp_sp_try 'MetaD_DeleteMPropertyFromName', @pidx output, @stime output
	SELECT @propid = dbo.MetaD_fnGetMPropertyID(@propname,@propentity)
	IF (@propid IS NULL)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('MetaD_DeleteMPropertyFromName: Property does not exist', 18, -1)
		RETURN -1
	END
	EXEC @nRet = dbo.MetaD_DeleteMProperty @propid,@force
	IF (@nRet <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('MetaD_DeleteMPropertyFromName: Unable to delete property ', 18, -1)
		RETURN @nRet
	END
	exec master..nqp_sp_done @pidx
	RETURN 0
END


GO


