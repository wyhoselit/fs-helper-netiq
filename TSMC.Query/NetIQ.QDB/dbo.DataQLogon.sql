IF OBJECT_ID ( 'dbo.DataQLogon', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DataQLogon]
GO


CREATE PROCEDURE [dbo].[DataQLogon]
	@machinename varchar(128), 
	@endpoint int,
	@dataid int
WITH ENCRYPTION
AS
SET NOCOUNT ON
SELECT @machinename=UPPER(@machinename)
BEGIN TRANSACTION DataQLogon
SAVE TRANSACTION DataQLogon
IF ((@endpoint IS NOT NULL) AND (NOT EXISTS(SELECT * FROM dbo.DataLogon WHERE DataID=@dataid AND MachineName=@machinename AND EndPoint=@endpoint))) OR
   ((@endpoint IS NULL) AND (NOT EXISTS(SELECT * FROM dbo.DataLogon WHERE DataID=@dataid AND MachineName=@machinename AND EndPoint IS NULL)))
BEGIN
  INSERT dbo.DataLogon(MachineName, EndPoint, DataID) VALUES(@machinename, @endpoint, @dataid)
  IF (@@ERROR <> 0)
  BEGIN
    ROLLBACK TRANSACTION DataQLogon
    COMMIT TRANSACTION DataQLogon
    RAISERROR('DataQLogon: failed for machine %s, dataid %d, endpoint %d',
      18, -1, @machinename, @dataid, @endpoint)
    RETURN -1
  END
END
COMMIT TRANSACTION DataQLogon
RETURN 0


GO


