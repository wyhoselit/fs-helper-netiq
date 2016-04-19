IF OBJECT_ID ( 'dbo.FetchAllMachineInfo', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchAllMachineInfo]
GO


CREATE PROCEDURE [dbo].[FetchAllMachineInfo]
	@getcount int,
	@mt int
WITH ENCRYPTION
AS
DECLARE @rc int
IF (@getcount=0)
BEGIN
  SELECT objid, msobjid, daylight, status, ms2objid, modificationtime
    FROM dbo.machineinfo
    WHERE modificationtime > @mt
END
ELSE
BEGIN
  IF (@mt < (SELECT ins_upt FROM dbo.modtime (NOLOCK) WHERE tabid=13)) 
    SELECT @rc = COUNT(objid)
      FROM dbo.machineinfo
      WHERE modificationtime > @mt
  ELSE
    SELECT @rc = 0
  RETURN @rc
END


GO


