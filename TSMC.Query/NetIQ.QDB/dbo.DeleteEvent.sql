IF OBJECT_ID ( 'dbo.DeleteEvent', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteEvent]
GO


CREATE PROCEDURE [dbo].[DeleteEvent]
	@eventid int
WITH ENCRYPTION
AS
DECLARE @rc int
BEGIN TRANSACTION DeleteEvent
SAVE TRANSACTION DeleteEvent

EXEC @rc = dbo.DeleteEventEx @eventid,0
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION DeleteEvent 
	COMMIT TRANSACTION DeleteEvent
	RETURN -1
END 
COMMIT TRANSACTION DeleteEvent
RETURN @rc


GO


