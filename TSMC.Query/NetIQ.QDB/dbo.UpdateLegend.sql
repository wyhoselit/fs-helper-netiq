IF OBJECT_ID ( 'dbo.UpdateLegend', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateLegend]
GO


CREATE PROCEDURE [dbo].[UpdateLegend]
	@dataid int,
	@legend varchar(128)
WITH ENCRYPTION
AS
UPDATE dbo.DataHeader
  SET Legend=@legend
  WHERE DataID=@dataid
IF (@@ERROR<>0 OR @@ROWCOUNT<>1)
BEGIN
  RAISERROR('UpdateLegend: failed to update dataid %d',18,-1,@dataid)
  RETURN -1
END
RETURN 0


GO


