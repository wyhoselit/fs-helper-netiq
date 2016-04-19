IF OBJECT_ID ( 'dbo.FetchVKSIDFromName', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchVKSIDFromName]
GO


CREATE PROCEDURE [dbo].[FetchVKSIDFromName]
	@ksname varchar(256),
	@vksid int OUT
WITH ENCRYPTION
AS
SELECT @vksid = dbo.fnFetchVKSIDFromName(@ksname)
IF @vksid is null
BEGIN
  RAISERROR('FetchVKSIDFromName: invalid ksname %s',18,-1,@ksname)
  RETURN -1
END

RETURN 0


GO


