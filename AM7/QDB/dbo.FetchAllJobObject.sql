IF OBJECT_ID ( 'dbo.FetchAllJobObject', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchAllJobObject]
GO


CREATE PROCEDURE [dbo].[FetchAllJobObject]
	@viewid int,
	@modifiedtime int
WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int
exec master..nqp_sp_try 'FetchAllJobObject', @pidx output, @stime output

IF (@viewid = 0 AND @modifiedtime = 0)
  SELECT JobID, TargetObjID, ModificationTime
    FROM dbo.JobObject (NOLOCK)
    ORDER BY JobID
ELSE
  IF (@modifiedtime > 0)
    SELECT J.JobID, J.TargetObjID, J.ModificationTime
		FROM dbo.JobObject J (NOLOCK), dbo.ViewHierarchy V (NOLOCK)
		WHERE V.ViewID=@viewid AND
		V.ObjID=J.TargetObjID AND
		J.ModificationTime > @modifiedtime
		ORDER BY J.JobID
  ELSE
	SELECT J.JobID, J.TargetObjID, J.ModificationTime
		FROM dbo.JobObject J (NOLOCK), dbo.ViewHierarchy V (NOLOCK)
		WHERE V.ViewID=@viewid AND
		V.ObjID=J.TargetObjID
		ORDER BY J.JobID

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


