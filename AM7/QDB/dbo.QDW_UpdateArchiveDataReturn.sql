IF OBJECT_ID ( 'dbo.QDW_UpdateArchiveDataReturn', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[QDW_UpdateArchiveDataReturn]
GO


CREATE PROCEDURE [dbo].[QDW_UpdateArchiveDataReturn]
WITH ENCRYPTION
AS
DECLARE @mt INT, @w_dataid INT, @w_time INT
CREATE TABLE #master (
	DataID int,
	Time int
)
CREATE TABLE #holder (
	DataID int,
	Time int
)

INSERT #master (DataID, Time)
 SELECT DataID, Time FROM dbo.QDW_ArchiveData

SET ROWCOUNT 200
INSERT #holder (DataID, Time)
 SELECT DataID, Time FROM #master
DELETE #master
SET ROWCOUNT 0




WHILE EXISTS (SELECT * FROM #holder)
BEGIN


	UPDATE dbo.ArchiveData
	 SET QDW_Flag = 0
	  FROM dbo.ArchiveData A, #holder B
	   WHERE A.DataID = B.DataID
	   AND A.Time <= B.Time
	   AND A.QDW_Flag IS NULL
	DELETE #holder
	SET ROWCOUNT 200
	INSERT #holder (DataID, Time)
	 SELECT DataID, Time FROM #master
	DELETE #master
	SET ROWCOUNT 0
END
EXEC dbo.QDW_FetchEndModTime 'ArchiveDataHeader', @mt OUTPUT

UPDATE dbo.QDW_DTSModTime
 SET StartModTime = @mt
  FROM dbo.QDW_DTSModTime 
   WHERE tabid = 886  

RETURN 0


GO


