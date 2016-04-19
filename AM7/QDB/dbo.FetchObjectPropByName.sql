IF OBJECT_ID ( 'dbo.FetchObjectPropByName', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchObjectPropByName]
GO


CREATE PROCEDURE [dbo].[FetchObjectPropByName]
	@objid INTEGER,
	@name VARCHAR(40)
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchObjectPropByName', @pidx output, @stime output

SET ROWCOUNT 1

IF (@name IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchObjectPropByName: can not have null objid or null name',18,-1)
	RETURN -1 
END

IF (@objid IS NULL)
BEGIN
	SELECT 	ObjID, Name, Format, ValueStr, ValueInt, ValueFloat, ValueDatetime, Status, ViewID
		FROM 	dbo.ObjectProp
		WHERE	Name=@name
	IF (@@ERROR <> 0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('FetchObjectPropByName: Failed: SELECT ObjID, Name, ... 1',18,-1)
		RETURN -1 
	END

END
ELSE
BEGIN
	SELECT 	ObjID, Name, Format, ValueStr, ValueInt, ValueFloat, ValueDatetime, Status, ViewID
		FROM 	dbo.ObjectProp
		WHERE	ObjID=@objid AND Name=@name
	IF (@@ERROR <> 0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('FetchObjectPropByName: Failed: SELECT ObjID, Name, ... 2',18,-1)
		RETURN -1 
	END
END

exec master..nqp_sp_done @pidx, @stime
SET ROWCOUNT 0
RETURN 0


GO


