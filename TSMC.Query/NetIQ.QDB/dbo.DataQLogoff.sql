IF OBJECT_ID ( 'dbo.DataQLogoff', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DataQLogoff]
GO


CREATE PROCEDURE [dbo].[DataQLogoff]
	@machinename varchar(128), 
	@endpoint int,
	@dataid int
WITH ENCRYPTION
AS
SET NOCOUNT ON
SELECT @machinename=UPPER(@machinename)
IF (@endpoint IS NOT NULL)
  DELETE dbo.DataLogon
    WHERE DataID=@dataid AND
	MachineName=@machinename AND
	EndPoint=@endpoint
ELSE
  DELETE dbo.DataLogon
    WHERE DataID=@dataid AND
	MachineName=@machinename AND
	EndPoint IS NULL
IF (@@ROWCOUNT <> 1 OR @@ERROR<>0)
BEGIN
  RAISERROR('DataQLogoff: failed for machine %s, dataid %d, endpoint %d',
    18, -1, @machinename, @dataid, @endpoint)
  RETURN -1
END
RETURN 0


GO


