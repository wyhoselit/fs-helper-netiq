IF OBJECT_ID ( 'dbo.FetchDataCnt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchDataCnt]
GO


CREATE PROCEDURE [dbo].[FetchDataCnt]
		@dataid int,
		@modifiedtime int
WITH ENCRYPTION
AS
DECLARE @rc int, @stime int, @pidx int
exec master..nqp_sp_try 'FetchDataCnt', @pidx output, @stime output

IF (@modifiedtime < (SELECT ins_upt FROM dbo.modtime (NOLOCK) WHERE tabid=5)) 
  IF (@modifiedtime > 0)
  SELECT @rc = COUNT(*)
    FROM dbo.Data (NOLOCK)
    WHERE DataID = @dataid AND ModificationTime > @modifiedtime
  ELSE
  SELECT @rc = COUNT(*)
    FROM dbo.Data (NOLOCK)
    WHERE DataID = @dataid
ELSE
  SELECT @rc = 0

exec master..nqp_sp_done @pidx, @stime
RETURN @rc


GO


