IF OBJECT_ID ( 'dbo.Del_tmpJobObj', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Del_tmpJobObj]
GO


CREATE PROCEDURE [dbo].[Del_tmpJobObj]
WITH ENCRYPTION
AS
DELETE dbo.tmpJobObj WHERE spid = @@SPID
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('Del_tmpJobObj: failed to DELETE tmpJobObj for spid %d',18,-1,@@SPID)
	RETURN -1
END
RETURN 0


GO


