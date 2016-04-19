IF OBJECT_ID ( 'dbo.CleanPropPt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CleanPropPt]
GO


CREATE PROCEDURE [dbo].[CleanPropPt]
WITH ENCRYPTION
AS
SET NOCOUNT ON

BEGIN TRANSACTION CleanPropPt
SAVE TRANSACTION CleanPropPt

CREATE TABLE #tmp1 (PropID int)
IF (@@ERROR<>0)
BEGIN
  ROLLBACK TRANSACTION CleanPropPt
  COMMIT TRANSACTION CleanPropPt
  RAISERROR('CleanPropPt: failed to create #tmp1',18,-1)
  RETURN -1
END



INSERT dbo.tmpcleantext (TextPointerID) SELECT PropID FROM dbo.Job (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  ROLLBACK TRANSACTION CleanPropPt
  COMMIT TRANSACTION CleanPropPt
  RAISERROR('CleanPropPt: failed to insert tmpcleantext from Job',18,-1)
  RETURN -1
END

INSERT dbo.tmpcleantext (TextPointerID) SELECT PropID FROM dbo.ParentJobProperty (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  ROLLBACK TRANSACTION CleanPropPt
  COMMIT TRANSACTION CleanPropPt
  RAISERROR('CleanPropPt: failed to insert tmpcleantext from ParentJobProperty',18,-1)
  RETURN -1
END

INSERT dbo.tmpcleantext (TextPointerID) SELECT PropID FROM dbo.ActionTmpl (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  ROLLBACK TRANSACTION CleanPropPt
  COMMIT TRANSACTION CleanPropPt
  RAISERROR('CleanPropPt: failed to insert tmpcleantext from ActionTmpl',18,-1)
  RETURN -1
END

INSERT dbo.tmpcleantext (TextPointerID) SELECT PropID FROM dbo.ActionParentProperty (NOLOCK)
IF (@@ERROR<>0)
BEGIN
  ROLLBACK TRANSACTION CleanPropPt
  COMMIT TRANSACTION CleanPropPt
  RAISERROR('CleanPropPt: failed to insert tmpcleantext from ActionParentProperty',18,-1)
  RETURN -1
END

INSERT #tmp1 
	SELECT DISTINCT B.PropID
	FROM 	dbo.tmpcleantext A FULL JOIN dbo.Props B
	ON 	A.TextPointerID = B.PropID
	WHERE	A.TextPointerID IS NULL
IF (@@ERROR<>0)
BEGIN
  ROLLBACK TRANSACTION CleanPropPt
  COMMIT TRANSACTION CleanPropPt
  RAISERROR('CleanPropPt: failed to insert #tmp1',18,-1)
  RETURN -1
END

DELETE 	dbo.Props
	FROM	#tmp1 B
	WHERE	dbo.Props.PropID = B.PropID
IF (@@ERROR <>0)
BEGIN
	ROLLBACK TRANSACTION CleanPropPt
	COMMIT TRANSACTION CleanPropPt
	RAISERROR('CleanPropPt: Failed to delete unneeded PropIDs', 18, -1)
	RETURN -1
END

TRUNCATE TABLE dbo.tmpcleantext

COMMIT TRANSACTION CleanPropPt
RETURN 0


GO


