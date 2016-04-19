IF OBJECT_ID ( 'dbo.QDW_ResetQDBForReport', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[QDW_ResetQDBForReport]
GO


CREATE PROCEDURE [dbo].[QDW_ResetQDBForReport]
WITH ENCRYPTION
AS
SET NOCOUNT ON
DELETE dbo.QDW_DTSModTime


IF NOT EXISTS (SELECT * FROM dbo.QDW_DTSModTime WHERE EndModTime = 2000000000)
  INSERT	dbo.QDW_DTSModTime (tabid, StartModTime, EndModTime, DTSLineage_Short)
   SELECT	tabid, 0, 2000000000, 0 FROM dbo.modtime
IF NOT EXISTS (SELECT * FROM dbo.QDW_DTSModTime WHERE tabid = 881)
  INSERT	dbo.QDW_DTSModTime (tabid, StartModTime, EndModTime, DTSLineage_Short)
   VALUES (881, 0, 0, 0)  
IF NOT EXISTS (SELECT * FROM dbo.QDW_DTSModTime WHERE tabid = 882)
  INSERT	dbo.QDW_DTSModTime (tabid, StartModTime, EndModTime, DTSLineage_Short)
   VALUES (882, 0, 0, 0)  
IF NOT EXISTS (SELECT * FROM dbo.QDW_DTSModTime WHERE tabid = 883)
  INSERT	dbo.QDW_DTSModTime (tabid, StartModTime, EndModTime, DTSLineage_Short)
   VALUES (883, 0, 0, 0)  
IF NOT EXISTS (SELECT * FROM dbo.QDW_DTSModTime WHERE tabid = 884)
  INSERT	dbo.QDW_DTSModTime (tabid, StartModTime, EndModTime, DTSLineage_Short)
   VALUES (884, 0, 0, 0)  
IF NOT EXISTS (SELECT * FROM dbo.QDW_DTSModTime WHERE tabid = 885)
  INSERT	dbo.QDW_DTSModTime (tabid, StartModTime, EndModTime, DTSLineage_Short)
   VALUES (885, 0, 0, 0)  
IF NOT EXISTS (SELECT * FROM dbo.QDW_DTSModTime WHERE tabid = 886)
  INSERT	dbo.QDW_DTSModTime (tabid, StartModTime, EndModTime, DTSLineage_Short)
   VALUES (886, 0, 2000000000, 0)  
IF NOT EXISTS (SELECT * FROM dbo.QDW_DTSModTime WHERE tabid = 887)
  INSERT	dbo.QDW_DTSModTime (tabid, StartModTime, EndModTime, DTSLineage_Short)
   VALUES (887, 0, 2000000000, 0)  
IF NOT EXISTS (SELECT * FROM dbo.QDW_DTSModTime WHERE tabid = 888)
  INSERT	dbo.QDW_DTSModTime (tabid, StartModTime, EndModTime, DTSLineage_Short)
   VALUES (888, 0, 2000000000, 0)  
IF NOT EXISTS (SELECT * FROM dbo.QDW_DTSModTime WHERE tabid = 889)
  INSERT	dbo.QDW_DTSModTime (tabid, StartModTime, EndModTime, DTSLineage_Short)
   VALUES (889, 0, 2000000000, 0)  
IF NOT EXISTS (SELECT * FROM dbo.QDW_DTSModTime WHERE tabid = 890)
  INSERT	dbo.QDW_DTSModTime (tabid, StartModTime, EndModTime, DTSLineage_Short)
   VALUES (890, 0, 2000000000, 0)  
IF NOT EXISTS (SELECT * FROM dbo.QDW_DTSModTime WHERE tabid = 891)
  INSERT	dbo.QDW_DTSModTime (tabid, StartModTime, EndModTime, DTSLineage_Short)
   VALUES (891, 0, 2000000000, 0)  
IF NOT EXISTS (SELECT * FROM dbo.QDW_DTSModTime WHERE tabid = 892)
  INSERT	dbo.QDW_DTSModTime (tabid, StartModTime, EndModTime, DTSLineage_Short)
   VALUES (892, 0, 2000000000, 0)  

UPDATE dbo.ArchiveData 
 SET QDW_Flag = NULL 
  WHERE QDW_Flag IS NOT NULL

UPDATE dbo.Event 
 SET QDW_Flag = NULL 
  WHERE QDW_Flag IS NOT NULL

UPDATE dbo.Job 
 SET QDW_Flag = NULL 
  WHERE QDW_Flag IS NOT NULL

UPDATE dbo.Object 
 SET QDW_Flag = NULL 
  WHERE QDW_Flag IS NOT NULL

UPDATE dbo.JobObject 
 SET QDW_Flag = NULL

UPDATE dbo.ViewHierarchy 
 SET QDW_Flag = NULL

UPDATE dbo.ViewServerObject 
 SET QDW_Flag = NULL

DELETE dbo.QDW_ArchiveData

RETURN 0


GO


