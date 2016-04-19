IF OBJECT_ID ( 'dbo.UpdateDataHeaderVal', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateDataHeaderVal]
GO


CREATE PROCEDURE [dbo].[UpdateDataHeaderVal]
	@id int,
	@dataid int,
	@val int
WITH ENCRYPTION
AS
DECLARE @rc int, @max int
SELECT @rc = 0
IF(@id=1)
BEGIN

  SELECT @rc=1, @max=val FROM dbo.GlobalPref WHERE id=4
  IF (@max = 0 OR (@val <> 0 AND @max >= @val))
  BEGIN
    UPDATE dbo.DataHeader SET LogLimit=@val WHERE DataID=@dataid
    IF (@@ERROR <> 0)  SELECT @rc = -1
  END
  ELSE
  BEGIN
    RAISERROR('UpdateDataHeaderVal: LogLimit(%d) > GlobalPref.DataLogLimit(%d)',
	18,-1,@val, @max)
    SELECT @rc = -1
  END
END
IF (@rc=1)
  RETURN 0
ELSE
BEGIN
  RAISERROR('UpdateDataHeaderVal: failed to update id %d to %d',18,-1,@id, @val)
  RETURN -1
END


GO


