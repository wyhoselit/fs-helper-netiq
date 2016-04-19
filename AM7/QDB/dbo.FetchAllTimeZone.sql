IF OBJECT_ID ( 'dbo.FetchAllTimeZone', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchAllTimeZone]
GO


CREATE PROCEDURE [dbo].[FetchAllTimeZone]
	@getcount int,
	@mt int
WITH ENCRYPTION
AS
DECLARE @rc int
IF (@getcount=0)
BEGIN
  SELECT id, objid, time, bias, activebias, mt
    FROM dbo.timezone
    WHERE mt > @mt
    ORDER BY id
END
ELSE
BEGIN
  IF (@mt < (SELECT ins_upt FROM dbo.modtime (NOLOCK) WHERE tabid=14)) 
    SELECT @rc = COUNT(id)
      FROM dbo.timezone
      WHERE mt > @mt
  ELSE
    SELECT @rc = 0
  RETURN @rc
END


GO


