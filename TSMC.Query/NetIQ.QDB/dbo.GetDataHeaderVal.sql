IF OBJECT_ID ( 'dbo.GetDataHeaderVal', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetDataHeaderVal]
GO


CREATE PROCEDURE [dbo].[GetDataHeaderVal]
	@id int,
	@dataid int,
	@val int output
WITH ENCRYPTION
AS
DECLARE @rc int
SELECT @rc = 0,@val = 0
IF(@id=1)
BEGIN
  SELECT @rc = 1
  SELECT @val=LogLimit FROM dbo.DataHeader WHERE DataID=@dataid
  IF (@@ERROR <> 0 OR @@ROWCOUNT <> 1)  SELECT @rc = -1
END
IF (@rc=1)
  RETURN 0
ELSE
BEGIN
  RAISERROR('GetDataHeaderVal: failed to get id %d of dataid %d',18,-1,@id,@dataid)
  RETURN -1
END


GO


