IF OBJECT_ID ( 'dbo.DeleteActionHistory', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteActionHistory]
GO


CREATE PROCEDURE [dbo].[DeleteActionHistory]
	@i_ahid int
WITH ENCRYPTION
AS
BEGIN TRANSACTION DeleteActionHistory
SAVE TRANSACTION DeleteActionHistory
DELETE dbo.ActionHistory WHERE AHID=@i_ahid
IF (@@ERROR<>0 OR @@ROWCOUNT<>1)
BEGIN
	ROLLBACK TRANSACTION DeleteActionHistory
	COMMIT TRANSACTION DeleteActionHistory
	RAISERROR('DeleteActionHistory: failed to delete actionid %d', 18, -1, @i_ahid)
	RETURN -1
END
COMMIT TRANSACTION DeleteActionHistory
RETURN 0


GO


