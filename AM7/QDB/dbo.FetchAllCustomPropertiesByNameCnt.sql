IF OBJECT_ID ( 'dbo.FetchAllCustomPropertiesByNameCnt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchAllCustomPropertiesByNameCnt]
GO




CREATE PROCEDURE [dbo].[FetchAllCustomPropertiesByNameCnt]
	@propName	varchar(40)
WITH ENCRYPTION
AS
DECLARE @rc int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchAllCustomPropertiesByNameCnt', @pidx output, @stime output

IF (@propName IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchAllCustomPropertyiesByNameCnt: cannot have null propName.',18,-1)
	RETURN -1 
END

SELECT 	@rc=COUNT(*)
	FROM 	dbo.ObjectProp
	WHERE	Name=@propName
IF (@@ERROR <> 0 OR @rc IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchAllCustomPropertyiesByNameCnt: failed in SELECT @rc=COUNT(*) FROM dbo.ObjectProp ... ',
		18,-1)
	RETURN -1 
END

exec master..nqp_sp_done @pidx, @stime
RETURN @rc


GO


