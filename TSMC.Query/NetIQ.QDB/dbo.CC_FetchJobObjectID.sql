IF OBJECT_ID ( 'dbo.CC_FetchJobObjectID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_FetchJobObjectID]
GO


CREATE PROCEDURE [dbo].[CC_FetchJobObjectID] @JobID int = null
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_FetchJobObjectID', @pidx output, @stime output


IF (@JobID is NULL)
BEGIN
RAISERROR('CC_FetchJobObjectID: JobID cannot be null.',18,-1)
RETURN -1
END

SELECT E.TargetObjID, T.TypeID FROM dbo.JobObject E (NOLOCK), 
dbo.Object O (NOLOCK), dbo.ObjectType T (NOLOCK) 
WHERE E.TargetObjID = O.ObjID AND O.TypeID = T.TypeID AND 
E.Status & 0x08000000=0 AND O.Status & 0x08000000=0 AND E.JobID = @JobID 

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


