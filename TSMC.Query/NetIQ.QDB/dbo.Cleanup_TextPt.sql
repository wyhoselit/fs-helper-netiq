IF OBJECT_ID ( 'dbo.Cleanup_TextPt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Cleanup_TextPt]
GO


CREATE  PROCEDURE [dbo].[Cleanup_TextPt]
@report_temp varchar(2000) OUT,
@reportonly int=1 
WITH ENCRYPTION
AS

DECLARE @maxpt int, @rowsdeleted int
SELECT @rowsdeleted = 0
SELECT @maxpt=MAX(TextPointerID) from TextPt


CREATE TABLE #tmp1 (TextPointerID int)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to create #tmp1',18,-1)
  RETURN -1
END


INSERT dbo.tmpcleantext (TextPointerID) 
 SELECT Value 
  FROM dbo.Preference 
   WHERE KeyName = 'EventFilterTextPointerID' 
   OR KeyName = 'JobFilterTextPointerID'
   OR KeyName = 'ComputerFilterTextPointerID'
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from Preferences',18,-1)
  RETURN -1
END



INSERT dbo.tmpcleantext (TextPointerID) SELECT KSDataSourceXMLPt FROM dbo.KS (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from KS.KSDataSourceXMLPt',18,-1)
  RETURN -1
END

INSERT dbo.tmpcleantext (TextPointerID) SELECT KSParameterXMLPt FROM dbo.KS (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from KS.KSDataSourceXMLPt',18,-1)
  RETURN -1
END

INSERT dbo.tmpcleantext (TextPointerID) SELECT KSScheduleXMLPt FROM dbo.KS (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from KS.KSDataSourceXMLPt',18,-1)
  RETURN -1
END

INSERT dbo.tmpcleantext (TextPointerID) SELECT KSActionXMLPt   FROM dbo.KS (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from KS.KSActionXMLPt',18,-1)
  RETURN -1
END

INSERT dbo.tmpcleantext (TextPointerID) SELECT KSAdvancedXMLPt FROM dbo.KS (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from KS.KSAdvancedXMLPt',18,-1)
  RETURN -1
END



INSERT dbo.tmpcleantext (TextPointerID) SELECT KSScriptXMLPt FROM dbo.KSScript (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from KSScript.KSScriptXMLPt',18,-1)
  RETURN -1
END



INSERT dbo.tmpcleantext (TextPointerID) SELECT KSStringDefXMLPt FROM dbo.KSStringDef (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from KSStringDef.KSStringDefXMLPt',18,-1)
  RETURN -1
END



INSERT dbo.tmpcleantext (TextPointerID) SELECT DataSourceXMLPt FROM dbo.Props (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from Props.DataSourceXMLPt',18,-1)
  RETURN -1
END

INSERT dbo.tmpcleantext (TextPointerID) SELECT ParameterXMLPt FROM dbo.Props (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from Props.ParameterXMLPt',18,-1)
  RETURN -1
END

INSERT dbo.tmpcleantext (TextPointerID) SELECT ScheduleXMLPt FROM dbo.Props (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from Props.ScheduleXMLPt',18,-1)
  RETURN -1
END

INSERT dbo.tmpcleantext (TextPointerID) SELECT ActionDefXMLPt FROM dbo.Props (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from Props.ActionDefXMLPt',18,-1)
  RETURN -1
END

INSERT dbo.tmpcleantext (TextPointerID) SELECT AdvanceXMLPt FROM dbo.Props (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from Props.AdvanceXMLPt',18,-1)
  RETURN -1
END

INSERT dbo.tmpcleantext (TextPointerID) SELECT PrivateObjListXMLPt  FROM dbo.Props (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from Props.PrivateObjListXMLPt',18,-1)
  RETURN -1
END

INSERT dbo.tmpcleantext (TextPointerID) SELECT JobScriptXMLPt FROM dbo.ParentJobScript (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from ParentJobScript.JobScriptXMLPt',18,-1)
  RETURN -1
END



INSERT dbo.tmpcleantext (TextPointerID) SELECT ActionScriptXMLPt FROM dbo.ActionBaseScript (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from ActionBaseScript.ActionScriptXMLPt',18,-1)
  RETURN -1
END


INSERT dbo.tmpcleantext (TextPointerID) SELECT DynamicLegendXMLPt FROM dbo.ArchiveDataHeader (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from ArchiveDataHeader.DynamicLegendXMLPt',18,-1)
  RETURN -1
END

INSERT dbo.tmpcleantext (TextPointerID) SELECT SchemaXMLPt FROM dbo.ArchiveDataHeader (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from ArchiveDataHeader.SchemaXMLPt',18,-1)
  RETURN -1
END



INSERT dbo.tmpcleantext (TextPointerID) SELECT DynamicLegendXMLPt FROM dbo.DataHeader (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from DataHeader.DynamicLegendXMLPt',18,-1)
  RETURN -1
END


INSERT dbo.tmpcleantext (TextPointerID) SELECT SchemaXMLPt FROM dbo.DataHeader (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from DataHeader.SchemaXMLPt',18,-1)
  RETURN -1
END



INSERT dbo.tmpcleantext (TextPointerID) SELECT ActionDefXMLPt FROM dbo.ActionTmpl (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from ActionTmpl.ActionDefXMLPt',18,-1)
  RETURN -1
END



INSERT dbo.tmpcleantext (TextPointerID) SELECT VirtualJobXMLPt FROM dbo.VirtualJob (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from VirtualJob.VirtualJobXMLPt',18,-1)
  RETURN -1
END



INSERT dbo.tmpcleantext (TextPointerID) SELECT XMLPt FROM dbo.Style (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from Style.XMLPt',18,-1)
  RETURN -1
END



INSERT dbo.tmpcleantext (TextPointerID) SELECT KSDataSourceXMLPt FROM dbo.__KS (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from __KS.KSDataSourceXMLPt',18,-1)
  RETURN -1
END


INSERT dbo.tmpcleantext (TextPointerID) SELECT KSParameterXMLPt FROM dbo.__KS (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from __KS.KSParameterXMLPt',18,-1)
  RETURN -1
END


INSERT dbo.tmpcleantext (TextPointerID) SELECT KSScheduleXMLPt FROM dbo.__KS (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from __KS.KSScheduleXMLPt',18,-1)
  RETURN -1
END


INSERT dbo.tmpcleantext (TextPointerID) SELECT KSActionXMLPt FROM dbo.__KS (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from __KS.KSActionXMLPt',18,-1)
  RETURN -1
END


INSERT dbo.tmpcleantext (TextPointerID) SELECT KSAdvancedXMLPt FROM dbo.__KS (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from __KS.KSAdvancedXMLPt',18,-1)
  RETURN -1
END


INSERT dbo.tmpcleantext (TextPointerID) SELECT KSObjListXMLPt FROM dbo.__KS (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from __KS.KSObjListXMLPt',18,-1)
  RETURN -1
END



INSERT dbo.tmpcleantext (TextPointerID) SELECT SQLTextPointerID FROM dbo.Rules (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from Rules.SQLTextPointerID',18,-1)
  RETURN -1
END



INSERT dbo.tmpcleantext (TextPointerID) SELECT TextPointerID FROM dbo.rpInfoGroup (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from rpInfoGroup.TextPointerID',18,-1)
  RETURN -1
END



INSERT dbo.tmpcleantext (TextPointerID) SELECT TextPointerID FROM dbo.QDW_Text (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert tmpcleantext from QDW_Text.TextPointerID',18,-1)
  RETURN -1
END

DELETE dbo.tmpcleantext
 WHERE TextPointerID IS NULL
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to remove NULL entries',18,-1)
  RETURN -1
END

INSERT #tmp1 
	SELECT DISTINCT B.TextPointerID
	FROM 	dbo.tmpcleantext A RIGHT JOIN dbo.TextPt B
	ON 	A.TextPointerID = B.TextPointerID
	WHERE	A.TextPointerID IS NULL
IF (@@ERROR<>0)
BEGIN
  RAISERROR('Cleanup_TextPt: failed to insert #tmp1',18,-1)
  RETURN -1
END

DELETE #tmp1
 WHERE TextPointerID IS NULL
 OR TextPointerID >=@maxpt
SELECT @rowsdeleted = COUNT(DISTINCT TextPointerID) FROM #tmp1
IF(@reportonly = 0)
BEGIN
	WHILE (EXISTS(SELECT TOP 1 1 FROM #tmp1))
	BEGIN
		BEGIN TRANSACTION Cleanup_TextPt
		DELETE dbo.TextPt WHERE dbo.TextPt.TextPointerID IN (SELECT TOP 10000 B.TextPointerID FROM #tmp1 B ORDER BY B.TextPointerID)
		IF (@@ERROR <>0)
		BEGIN
			ROLLBACK TRANSACTION Cleanup_TextPt
			RAISERROR('Cleanup_TextPt: Failed to delete unwanted Textpointers', 18, -1)
			RETURN -1
		END
	
		DELETE #tmp1 WHERE #tmp1.TextPointerID IN (SELECT TOP 10000 B.TextPointerID FROM #tmp1 B ORDER BY B.TextPointerID)
		
		
		
		IF (@@ERROR <>0)
		BEGIN
			ROLLBACK TRANSACTION Cleanup_TextPt
			RAISERROR('Cleanup_TextPt: Failed to delete unwanted Textpointers', 18, -1)
			RETURN -1
		END
		ELSE
		BEGIN
		COMMIT TRANSACTION Cleanup_TextPt
		END
	END
END

TRUNCATE TABLE dbo.tmpcleantext

IF(@reportonly = 1)
BEGIN
	IF(@rowsdeleted > 10000)
		SELECT @report_temp = 'Cleanup will delete ' + CONVERT(varchar,@rowsdeleted) + ' or more rows from dbo.TextPt' + CHAR(10) + CHAR(13) + 'It is recommended that you run AMAdmin_RepositoryCleanup knowledge script to clean repository'
	ELSE
		SELECT @report_temp = 'Cleanup will delete ' + CONVERT(varchar,@rowsdeleted) + ' or more rows from dbo.TextPt'
END


IF(@reportonly = 0)
SELECT @report_temp = 'Deleted ' + CONVERT(varchar,@rowsdeleted) + ' orphaned data rows from dbo.TextPt '

RETURN 0


GO


