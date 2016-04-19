IF OBJECT_ID ( 'dbo.DeleteComponentByName', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteComponentByName]
GO


CREATE PROCEDURE [dbo].[DeleteComponentByName]
	@componentname varchar(128)
WITH ENCRYPTION
AS
DECLARE @componentid int, @rc int
SELECT @componentid=ComponentID FROM dbo.Component WHERE Name=@componentname
IF (@@ROWCOUNT<>1 OR @@ERROR <> 0)
BEGIN
	RAISERROR('DeleteComponentByName: invalid component name %s',18,-1,@componentname)
	RETURN -1
END
EXEC @rc = dbo.DeleteComponent @componentid
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	RAISERROR('DeleteComponentByName: dbo.DeleteComponent failed; component name %s',18,-1,@componentname)
	RETURN -1
END
RETURN @rc


GO


