IF OBJECT_ID ( 'dbo.FetchData', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchData]
GO


CREATE PROCEDURE [dbo].[FetchData]
	@dataid int ,
	@modificationtime int,
	@force int
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchData', @pidx output, @stime output

IF (@force=0)
  SELECT Value,
	Time,
	CASE	WHEN Detailshort IS NOT NULL THEN CONVERT(varchar(128) , Detailshort)
		WHEN Detaillong IS NOT NULL THEN CONVERT(varchar(128) , Detaillong)
		ELSE NULL
	END,
	ModificationTime
    FROM dbo.Data (NOLOCK)
    WHERE DataID = @dataid AND
	ModificationTime > @modificationtime
ELSE
  SELECT Value,
	Time,
	CASE	WHEN Detailshort IS NOT NULL THEN CONVERT(varchar(128) , Detailshort)
		WHEN Detaillong IS NOT NULL THEN CONVERT(varchar(128) , Detaillong)
		ELSE NULL
	END,
	ModificationTime
    FROM dbo.Data (NOLOCK)
    WHERE DataID = @dataid AND
	ModificationTime > @modificationtime
    ORDER BY ModificationTime

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


