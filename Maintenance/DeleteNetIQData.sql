Declare @Done bit
SET @Done=0

While (@Done= 0)
  begin
    DELETE TOP (10000) FROM [QDBDemo].[dbo].[Data] -- that number can be tweaked.
    IF @@RowCount = 1000
      SET @Done = 1
    CHECKPOINT
  END


SET @Done=0

While (@Done= 0)
  begin
    DELETE TOP (10000) FROM [QDBDemo].dbo.ArchiveData -- that number can be tweaked.
    IF @@RowCount = 1000
      SET @Done = 1
    CHECKPOINT
  END


SET @Done=0

While (@Done= 0)
  begin
    DELETE TOP (10000) FROM [QDBDemo].dbo.ArcAvgHourlyData -- that number can be tweaked.
    IF @@RowCount = 1000
      SET @Done = 1
    CHECKPOINT
  END


SET @Done=0

While (@Done= 0)
  begin
    DELETE TOP (10000) FROM [QDBDemo].dbo.ActionHistory -- that number can be tweaked.
    IF @@RowCount = 1000
      SET @Done = 1
    CHECKPOINT
  END

SET @Done=0

While (@Done= 0)
  begin
    DELETE TOP (10000) FROM [QDBDemo].dbo.ArcAvgMonthlyData -- that number can be tweaked.
    IF @@RowCount = 1000
      SET @Done = 1
    CHECKPOINT
  END

