IF OBJECT_ID ( 'dbo.FetchAllCustomPropertiesByName', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchAllCustomPropertiesByName]
GO




CREATE PROCEDURE [dbo].[FetchAllCustomPropertiesByName]
	@propName	varchar(40)
WITH ENCRYPTION
AS

DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchAllCustomPropertiesByName', @pidx output, @stime output

IF (@propName IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchAllCustomPropertyiesByName: cannot have null propName.',18,-1)
	RETURN -1 
END

SELECT 	ObjID, Name, Format, ValueStr, ValueInt, ValueFloat, ValueDatetime, Status, ViewID
	FROM 	dbo.ObjectProp
	WHERE	Name=@propName
IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchAllCustomPropertyiesByName: failed in SELECT @rc=COUNT(*) FROM dbo.ObjectProp ... ',
		18,-1)
	RETURN -1 
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


