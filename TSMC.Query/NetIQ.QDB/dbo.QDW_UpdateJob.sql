IF OBJECT_ID ( 'dbo.QDW_UpdateJob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[QDW_UpdateJob]
GO


CREATE PROCEDURE [dbo].[QDW_UpdateJob] 
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'QDW_UpdateJob', @pidx output, @stime output
DELETE dbo.QDW_JobID
DELETE dbo.QDW_Text

INSERT dbo.QDW_JobID (JobID, ds, pa, sc, ad, ac)
 SELECT A.JobID, B.DataSourceXMLPt, B.ParameterXMLPt, B.ScheduleXMLPt, B.AdvanceXMLPt, B.ActionDefXMLPt
  FROM dbo.Job A (NOLOCK), dbo.Props B
   WHERE A.QDW_Flag IS NULL
   AND A.ParentJobID IS NOT NULL  
   AND A.PropID = B.PropID

INSERT dbo.QDW_Text (TextPointerID) SELECT DISTINCT ds FROM dbo.QDW_JobID WHERE ds IS NOT NULL
INSERT dbo.QDW_Text (TextPointerID) SELECT DISTINCT pa FROM dbo.QDW_JobID WHERE pa IS NOT NULL
INSERT dbo.QDW_Text (TextPointerID) SELECT DISTINCT sc FROM dbo.QDW_JobID WHERE sc IS NOT NULL
INSERT dbo.QDW_Text (TextPointerID) SELECT DISTINCT ad FROM dbo.QDW_JobID WHERE ad IS NOT NULL
INSERT dbo.QDW_Text (TextPointerID) SELECT DISTINCT ac FROM dbo.QDW_JobID WHERE ac IS NOT NULL
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


