IF OBJECT_ID ( 'dbo.FetchAllViewsCnt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchAllViewsCnt]
GO


CREATE PROCEDURE [dbo].[FetchAllViewsCnt]
	@modifiedtime int
WITH ENCRYPTION
AS
DECLARE @rc int
IF (@modifiedtime < (SELECT ins_upt FROM dbo.modtime (NOLOCK) WHERE tabid=6)) 
  SELECT @rc=COUNT(*) FROM dbo.Views WHERE ModificationTime > @modifiedtime
ELSE
  SELECT @rc=0
RETURN @rc


GO


