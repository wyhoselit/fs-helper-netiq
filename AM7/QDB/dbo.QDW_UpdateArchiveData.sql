IF OBJECT_ID ( 'dbo.QDW_UpdateArchiveData', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[QDW_UpdateArchiveData]
GO


CREATE PROCEDURE [dbo].[QDW_UpdateArchiveData] 

WITH ENCRYPTION
AS
SET NOCOUNT ON

DELETE dbo.QDW_ArchiveData 

INSERT dbo.QDW_ArchiveData (DataID)
 SELECT A.DataID
  FROM dbo.ArchiveDataHeader A 
    WHERE A.QDW_Flag = 1

CREATE TABLE #tmp
( DataID int NOT NULL, 
  Time int NOT NULL)

INSERT #tmp (DataID, Time)
 SELECT A.DataID, Max(A.Time) 
  FROM dbo.ArchiveData A (NOLOCK), dbo.QDW_ArchiveData B
   WHERE A.DataID = B.DataID
   AND QDW_Flag IS NULL
    GROUP BY A.DataID

UPDATE dbo.QDW_ArchiveData
 SET Time = B.Time
  FROM dbo.QDW_ArchiveData A, #tmp B
   WHERE A.DataID = B.DataID

DELETE dbo.QDW_ArchiveData
 WHERE Time = 0
RETURN 0


GO


