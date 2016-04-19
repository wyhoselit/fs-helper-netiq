IF OBJECT_ID ( 'dbo.UpdatePtCount', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdatePtCount]
GO


CREATE PROCEDURE [dbo].[UpdatePtCount]
WITH ENCRYPTION
AS

DECLARE @mt int

IF (NOT EXISTS (SELECT DataID FROM dbo.DataHeader)) RETURN 0

CREATE TABLE #upc (dataid int null, ptcount int null)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('UpdatePtCount: failed to create table #upc',18,-1)
  RETURN -1
END

INSERT #upc (dataid, ptcount) SELECT D.DataID, COUNT(*) FROM dbo.Data D (NOLOCK) GROUP BY D.DataID
IF (@@ERROR<>0)
BEGIN
  RAISERROR('UpdatePtCount: failed to insert table #upc',18,-1)
  RETURN -1
END

EXEC master..nq_time @mt output

UPDATE dbo.DataHeader
	SET dbo.DataHeader.PtCount=#upc.ptcount,
		dbo.DataHeader.ModificationTime = @mt
	FROM #upc 
	WHERE dbo.DataHeader.DataID=#upc.dataid
IF (@@ERROR<>0)
BEGIN
  RAISERROR('UpdatePtCount: failed to update DataHeader.PtCount',18,-1)
  RETURN -1
END

RETURN 0


GO


