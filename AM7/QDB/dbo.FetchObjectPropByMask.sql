IF OBJECT_ID ( 'dbo.FetchObjectPropByMask', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchObjectPropByMask]
GO


CREATE PROCEDURE [dbo].[FetchObjectPropByMask]
	@objid INTEGER,
	@status int,
	@viewid int
WITH ENCRYPTION
AS
IF (@objid IS NULL)
BEGIN
	RAISERROR('FetchObjectPropByMask: can not have null objid ',18,-1)
	RETURN -1 
END

IF (@status = 0)
	SET @status = 0xFF	

IF (@viewid IS NULL)
	SELECT 	ObjID, Name, Format, ValueStr, ValueInt, ValueFloat, ValueDatetime, Status, ViewID
		FROM 	dbo.ObjectProp
		WHERE	ObjID=@objid AND Status & @status=Status 
ELSE
	SELECT 	ObjID, Name, Format, ValueStr, ValueInt, ValueFloat, ValueDatetime, Status, ViewID
		FROM 	dbo.ObjectProp
		WHERE	ObjID=@objid AND Status & @status=Status AND ViewID = @viewid
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('FetchObjectPropByMask: failed in SELECT ObjID, ... FROM dbo.ObjectProp ... ',
		18,-1)
	RETURN -1 
END


RETURN 0


GO


