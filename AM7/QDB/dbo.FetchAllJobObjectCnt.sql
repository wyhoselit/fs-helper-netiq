IF OBJECT_ID ( 'dbo.FetchAllJobObjectCnt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchAllJobObjectCnt]
GO


CREATE PROCEDURE [dbo].[FetchAllJobObjectCnt]
	@viewid int,
	@modifiedtime int
WITH ENCRYPTION
AS
DECLARE @rc int
DECLARE @pidx int, @stime int
exec master..nqp_sp_try 'FetchAllJobObjectCnt', @pidx output, @stime output

IF (@viewid = 0 AND @modifiedtime = 0)
  SELECT @rc = COUNT(*) FROM dbo.JobObject (NOLOCK)
ELSE
IF (@modifiedtime < (SELECT ins_upt FROM dbo.modtime (NOLOCK) WHERE tabid=12)) 
  IF (@modifiedtime > 0)
    SELECT @rc=COUNT(*)
      FROM dbo.JobObject J (NOLOCK), dbo.ViewHierarchy V (NOLOCK)
     WHERE V.ViewID=@viewid AND
	   V.ObjID=J.TargetObjID AND
	   J.ModificationTime > @modifiedtime
  ELSE
    SELECT @rc=COUNT(*)
      FROM dbo.JobObject J (NOLOCK), dbo.ViewHierarchy V (NOLOCK)
     WHERE V.ViewID=@viewid AND
	   V.ObjID=J.TargetObjID 
ELSE
  SELECT @rc = 0

exec master..nqp_sp_done @pidx, @stime
RETURN @rc


GO


