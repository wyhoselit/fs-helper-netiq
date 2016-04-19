IF OBJECT_ID ( 'dbo.FetchDataHeaderCnt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchDataHeaderCnt]
GO


CREATE PROCEDURE [dbo].[FetchDataHeaderCnt]
		@modifiedtime int,
		@viewid int
WITH ENCRYPTION
AS
DECLARE @rc int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchDataHeaderCnt', @pidx output, @stime output
IF (@modifiedtime < (SELECT ins_upt FROM dbo.modtime (NOLOCK) WHERE tabid=4)) 
BEGIN
  IF (@viewid = 0)
	  SELECT @rc = COUNT(*)
		FROM dbo.DataHeader (NOLOCK) 
		WHERE ModificationTime > @modifiedtime
                AND   Status & 0x08000000 = 0
  ELSE
	  SELECT @rc = COUNT(DISTINCT D.DataID)
		FROM dbo.DataHeader D (NOLOCK), dbo.ViewHierarchy V (NOLOCK), dbo.JobObject J (NOLOCK)
		WHERE D.JobID = J.JobID
		AND   J.TargetObjID = V.ObjID
		AND   V.ViewID = @viewid
		AND   D.ModificationTime > @modifiedtime
		AND   V.Status & 0x08000000 = 0
		AND   J.Status & 0x08000000 = 0
		AND   D.Status & 0x08000000 = 0
END
ELSE
  SELECT @rc = 0
exec master..nqp_sp_done @pidx, @stime
RETURN @rc


GO


