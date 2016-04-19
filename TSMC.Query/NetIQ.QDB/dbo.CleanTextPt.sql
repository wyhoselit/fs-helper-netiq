IF OBJECT_ID ( 'dbo.CleanTextPt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CleanTextPt]
GO


CREATE PROCEDURE [dbo].[CleanTextPt]
WITH ENCRYPTION
AS
DECLARE @rc int
DECLARE @maxpt int

SELECT @maxpt=MAX(TextPointerID) from TextPt



CREATE TABLE #tmp1 (TextPointerID int)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CleanTextPt: failed to create #tmp1',18,-1)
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
  RAISERROR('CleanTextPt: failed to insert tmpcleantext from Preferences',18,-1)
  RETURN -1
END



INSERT dbo.tmpcleantext (TextPointerID) SELECT KSDataSourceXMLPt FROM dbo.KS (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CleanTextPt: failed to insert tmpcleantext from KS.KSDataSourceXMLPt',18,-1)
  RETURN -1
END

INSERT dbo.tmpcleantext (TextPointerID) SELECT KSParameterXMLPt FROM dbo.KS (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CleanTextPt: failed to insert tmpcleantext from KS.KSDataSourceXMLPt',18,-1)
  RETURN -1
END

INSERT dbo.tmpcleantext (TextPointerID) SELECT KSScheduleXMLPt FROM dbo.KS (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CleanTextPt: failed to insert tmpcleantext from KS.KSDataSourceXMLPt',18,-1)
  RETURN -1
END

INSERT dbo.tmpcleantext (TextPointerID) SELECT KSActionXMLPt   FROM dbo.KS (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CleanTextPt: failed to insert tmpcleantext from KS.KSActionXMLPt',18,-1)
  RETURN -1
END

INSERT dbo.tmpcleantext (TextPointerID) SELECT KSAdvancedXMLPt FROM dbo.KS (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CleanTextPt: failed to insert tmpcleantext from KS.KSAdvancedXMLPt',18,-1)
  RETURN -1
END



INSERT dbo.tmpcleantext (TextPointerID) SELECT KSScriptXMLPt FROM dbo.KSScript (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CleanTextPt: failed to insert tmpcleantext from KSScript.KSScriptXMLPt',18,-1)
  RETURN -1
END



INSERT dbo.tmpcleantext (TextPointerID) SELECT KSStringDefXMLPt FROM dbo.KSStringDef (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CleanTextPt: failed to insert tmpcleantext from KSStringDef.KSStringDefXMLPt',18,-1)
  RETURN -1
END



INSERT dbo.tmpcleantext (TextPointerID) SELECT DataSourceXMLPt FROM dbo.Props (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CleanTextPt: failed to insert tmpcleantext from Props.DataSourceXMLPt',18,-1)
  RETURN -1
END

INSERT dbo.tmpcleantext (TextPointerID) SELECT ParameterXMLPt FROM dbo.Props (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CleanTextPt: failed to insert tmpcleantext from Props.ParameterXMLPt',18,-1)
  RETURN -1
END

INSERT dbo.tmpcleantext (TextPointerID) SELECT ScheduleXMLPt FROM dbo.Props (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CleanTextPt: failed to insert tmpcleantext from Props.ScheduleXMLPt',18,-1)
  RETURN -1
END

INSERT dbo.tmpcleantext (TextPointerID) SELECT ActionDefXMLPt FROM dbo.Props (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CleanTextPt: failed to insert tmpcleantext from Props.ActionDefXMLPt',18,-1)
  RETURN -1
END

INSERT dbo.tmpcleantext (TextPointerID) SELECT AdvanceXMLPt FROM dbo.Props (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CleanTextPt: failed to insert tmpcleantext from Props.AdvanceXMLPt',18,-1)
  RETURN -1
END

INSERT dbo.tmpcleantext (TextPointerID) SELECT PrivateObjListXMLPt  FROM dbo.Props (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CleanTextPt: failed to insert tmpcleantext from Props.PrivateObjListXMLPt',18,-1)
  RETURN -1
END

INSERT dbo.tmpcleantext (TextPointerID) SELECT JobScriptXMLPt FROM dbo.ParentJobScript (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CleanTextPt: failed to insert tmpcleantext from ParentJobScript.JobScriptXMLPt',18,-1)
  RETURN -1
END



INSERT dbo.tmpcleantext (TextPointerID) SELECT ActionScriptXMLPt FROM dbo.ActionBaseScript (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CleanTextPt: failed to insert tmpcleantext from ActionBaseScript.ActionScriptXMLPt',18,-1)
  RETURN -1
END


INSERT dbo.tmpcleantext (TextPointerID) SELECT DynamicLegendXMLPt FROM dbo.ArchiveDataHeader (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CleanTextPt: failed to insert tmpcleantext from ArchiveDataHeader.DynamicLegendXMLPt',18,-1)
  RETURN -1
END

INSERT dbo.tmpcleantext (TextPointerID) SELECT SchemaXMLPt FROM dbo.ArchiveDataHeader (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CleanTextPt: failed to insert tmpcleantext from ArchiveDataHeader.SchemaXMLPt',18,-1)
  RETURN -1
END

DELETE dbo.tmpcleantext
 WHERE TextPointerID IS NULL
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CleanTextPt: failed to remove NULL entries',18,-1)
  RETURN -1
END

INSERT #tmp1 
	SELECT DISTINCT B.TextPointerID
	FROM 	dbo.tmpcleantext A RIGHT JOIN dbo.TextPt B
	ON 	A.TextPointerID = B.TextPointerID
	WHERE	A.TextPointerID IS NULL
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CleanTextPt: failed to insert #tmp1',18,-1)
  RETURN -1
END

DELETE #tmp1
 WHERE TextPointerID IS NULL
 OR TextPointerID >=@maxpt

BEGIN TRANSACTION CleanTextPt
SAVE TRANSACTION CleanTextPt

DELETE 	dbo.TextPt
	FROM	#tmp1 B
	WHERE	dbo.TextPt.TextPointerID = B.TextPointerID
IF (@@ERROR <>0)
BEGIN
	ROLLBACK TRANSACTION CleanTextPt
	COMMIT TRANSACTION CleanTextPt
	RAISERROR('CleanTextPt: Failed to delete unwanted Textpointers', 18, -1)
	RETURN -1
END

TRUNCATE TABLE dbo.tmpcleantext

COMMIT TRANSACTION CleanTextPt
RETURN 0


GO


