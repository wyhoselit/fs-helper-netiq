IF OBJECT_ID ( 'dbo.FetchJobObjectCnt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchJobObjectCnt]
GO


CREATE PROCEDURE [dbo].[FetchJobObjectCnt]
 @jobid int,
 @cnt int output
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchJobObjectCnt', @pidx output, @stime output

IF EXISTS (SELECT JobID FROM dbo.Job (NOLOCK) WHERE JobID=@jobid AND Status&0x08000000=0)
BEGIN
  
SELECT @cnt = COUNT(E.TargetObjID)
		FROM dbo.JobObject E (NOLOCK),
			 dbo.Object O (NOLOCK),
			 dbo.ObjectType T (NOLOCK)
	  WHERE E.JobID = @jobid
		AND E.TargetObjID = O.ObjID
		AND O.TypeID = T.TypeID
		AND E.Status & 0x08000000=0
		AND O.Status & 0x08000000=0
END
ELSE
BEGIN
  SELECT @cnt = 0
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


