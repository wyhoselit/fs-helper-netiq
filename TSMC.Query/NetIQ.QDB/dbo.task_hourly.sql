IF OBJECT_ID ( 'dbo.task_hourly', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[task_hourly]
GO


CREATE PROCEDURE [dbo].[task_hourly]
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
DECLARE @mark binary(8)
SET NOCOUNT ON
exec master..nqp_sp_try 'task_hourly', @pidx output, @stime output

UPDATE STATISTICS dbo.Event
UPDATE STATISTICS dbo.Job
UPDATE STATISTICS dbo.ParentJobProperty
UPDATE STATISTICS dbo.ParentJobScript
UPDATE STATISTICS dbo.Data
UPDATE STATISTICS dbo.DataHeader
UPDATE STATISTICS dbo.EventDetail
UPDATE STATISTICS dbo.Props
UPDATE STATISTICS dbo.TextPt
EXEC sp_recompile 'dbo.Event'
EXEC sp_recompile 'dbo.Job'
EXEC sp_recompile 'dbo.ParentJobProperty'
EXEC sp_recompile 'dbo.ParentJobScript'
EXEC sp_recompile 'dbo.Data'
EXEC sp_recompile 'dbo.DataHeader'
EXEC sp_recompile 'dbo.EventDetail'
EXEC sp_recompile 'dbo.Props'
EXEC sp_recompile 'dbo.TextPt'





CREATE TABLE #objects (
	ObjID int NOT NULL
)
INSERT #objects (ObjID)
 SELECT ObjID
  FROM dbo.Object (NOLOCK)
   WHERE JobCount > 0
   AND Status & 0x08000000 = 0

CREATE TABLE #jobObjects (
	ObjID int NOT NULL
)

INSERT #jobObjects (ObjID)
 SELECT DISTINCT A.TargetObjID
  FROM dbo.JobObject A (NOLOCK), dbo.Job B (NOLOCK)
   WHERE A.JobID = B.JobID
   AND B.Status & 0x08000001 = 0x1  
   AND A.Status & 0x08000000 = 0

DELETE #objects 
 WHERE ObjID IN (SELECT ObjID FROM #jobObjects)  

UPDATE dbo.Object
 SET JobCount = 0
  WHERE ObjID IN (SELECT ObjID FROM #objects)




SELECT @mark = NULL
SELECT @mark = LastMarkQDB FROM dbo.MPropertyLastSync WHERE UPPER(TableName) = N'MPROPERTYVALUEINT'
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('task_hourly: Failed to get last marker for int property',18,-1)
	RETURN -1
END
DELETE dbo.MPropertyValueInt WHERE (Status & 
		dbo.MetaD_fnGetMPropertyValueStatusFromName(N'PROPVALUE_STATUS_DELETED')) <> 0
		AND RowStamp < ISNULL(@mark,0xffffffffffffffff)

SELECT @mark = NULL
SELECT @mark = LastMarkQDB FROM dbo.MPropertyLastSync WHERE UPPER(TableName) = N'MPROPERTYVALUESTRING'
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('task_hourly: Failed to get last marker for string property',18,-1)
	RETURN -1
END
DELETE dbo.MPropertyValueString WHERE (Status & 
		dbo.MetaD_fnGetMPropertyValueStatusFromName(N'PROPVALUE_STATUS_DELETED')) <> 0
		AND RowStamp < ISNULL(@mark,0xffffffffffffffff)

SELECT @mark = NULL
SELECT @mark = LastMarkQDB FROM dbo.MPropertyLastSync WHERE UPPER(TableName) = N'MPROPERTYVALUEFLOAT'
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('task_hourly: Failed to get last marker for float property',18,-1)
	RETURN -1
END
DELETE dbo.MPropertyValueFloat WHERE (Status & 
		dbo.MetaD_fnGetMPropertyValueStatusFromName(N'PROPVALUE_STATUS_DELETED')) <> 0
		AND RowStamp < ISNULL(@mark,0xffffffffffffffff)

SELECT @mark = NULL
SELECT @mark = LastMarkQDB FROM dbo.MPropertyLastSync WHERE UPPER(TableName) = N'MPROPERTYVALUEDATETIME'
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('task_hourly: Failed to get last marker for datetime property',18,-1)
	RETURN -1
END
DELETE dbo.MPropertyValueDatetime WHERE (Status & 
		dbo.MetaD_fnGetMPropertyValueStatusFromName(N'PROPVALUE_STATUS_DELETED')) <> 0
		AND RowStamp < ISNULL(@mark,0xffffffffffffffff)

SELECT @mark = NULL
SELECT @mark = LastMarkQDB FROM dbo.MPropertyLastSync WHERE UPPER(TableName) = N'MPROPERTYVALUETEXT'
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('task_hourly: Failed to get last marker for text property',18,-1)
	RETURN -1
END
DELETE dbo.MPropertyValueText WHERE (Status & 
		dbo.MetaD_fnGetMPropertyValueStatusFromName(N'PROPVALUE_STATUS_DELETED')) <> 0
		AND RowStamp < ISNULL(@mark,0xffffffffffffffff)

SELECT @mark = NULL
SELECT @mark = LastMarkQDB FROM dbo.MPropertyLastSync WHERE UPPER(TableName) = N'MPROPERTYVALUEBINARY'
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('task_hourly: Failed to get last marker for binary property',18,-1)
	RETURN -1
END
DELETE dbo.MPropertyValueBinary WHERE (Status & 
		dbo.MetaD_fnGetMPropertyValueStatusFromName(N'PROPVALUE_STATUS_DELETED')) <> 0
		AND RowStamp < ISNULL(@mark,0xffffffffffffffff)	




SELECT @mark = NULL
SELECT @mark = LastMarkQDB FROM dbo.MPropertyLastSync WHERE UPPER(TableName) = N'PARAMETEROVERRIDES'
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('task_hourly: Failed to get last marker for parameter overrides',18,-1)
	RETURN -1
END
DELETE dbo.ParameterOverrides WHERE (status & 
		dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED')) <> 0
		AND rowstamp < ISNULL(@mark,0xffffffffffffffff)	
		


exec master..nqp_sp_done @pidx, @stime


GO


