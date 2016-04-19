IF OBJECT_ID ( 'dbo.DeleteActionTmpl', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteActionTmpl]
GO


CREATE PROCEDURE [dbo].[DeleteActionTmpl]
	@i_ownerjobid int
WITH ENCRYPTION
AS

DECLARE @mt int
EXEC master..nq_time @mt output

DELETE dbo.ActionTmpl WHERE OwnerJobID=@i_ownerjobid
IF (@@ERROR<>0 OR @@ROWCOUNT < 1)
BEGIN
  RAISERROR('DeleteActionTmpl: failed to delete ownerjobid %d', 18, -1, @i_ownerjobid)
  RETURN -1
END


UPDATE dbo.Job
	SET Status = Status & 0xFEFFFFFF, ModificationTime = @mt
	WHERE JobID = @i_ownerjobid
IF (@@ERROR <>0)
BEGIN
	RAISERROR('DeleteActionTmpl: failed to set Job.Status, i_ownerjobid %d', 18, -1, @i_ownerjobid)
	RETURN -1
END

RETURN 0


GO


