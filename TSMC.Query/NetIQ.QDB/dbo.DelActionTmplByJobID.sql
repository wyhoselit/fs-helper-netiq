IF OBJECT_ID ( 'dbo.DelActionTmplByJobID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DelActionTmplByJobID]
GO


CREATE PROCEDURE [dbo].[DelActionTmplByJobID]
	@ownerjobid int,
	@isparent int OUTPUT,
	@versid int = NULL
WITH ENCRYPTION
AS

SET NOCOUNT ON
DECLARE @parentjobid int, @rc int
SELECT @parentjobid = ParentJobID FROM dbo.Job WHERE JobID=@ownerjobid AND Status&0x08000000=0
IF ((@@ROWCOUNT<>1) OR (@@ERROR<>0))
BEGIN
  RAISERROR('DelActionTmplByJobID: invalid jobid %d',18,-1,@ownerjobid)
  RETURN -1
END
IF (@parentjobid IS NULL) 
	SELECT @isparent = 1
ELSE
	SELECT @isparent = 0

EXEC @rc = dbo.DelActionTmplCascade @ownerjobid, 0, @versid
IF ((@rc <> 0) OR (@@ERROR<>0))
BEGIN
  RAISERROR('DelActionTmplByJobID: failed deleting children base script action jobs for parentjobid = %d',18,-1,@ownerjobid)
  RETURN -1
END
RETURN 0


GO


