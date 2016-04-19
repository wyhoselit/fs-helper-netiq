IF OBJECT_ID ( 'dbo.CheckJobObjectFromMonitoringPolicy', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CheckJobObjectFromMonitoringPolicy]
GO


CREATE PROCEDURE [dbo].[CheckJobObjectFromMonitoringPolicy] 
	@ksname varchar(256), 
	@versid int,
	@machobjid int
WITH ENCRYPTION
AS


CREATE TABLE #otID (
	TypeID int NOT NULL,
	Platform int NOT NULL 
)
INSERT #otID (TypeID,Platform) 
 SELECT DISTINCT A.TypeID, B.Platform 
  FROM dbo.KS_ObjectType A, dbo.KS B
   WHERE B.Name = @ksname
   AND B.VersID = @versid
   AND B.KSID = A.KSID
IF (@@ERROR<>0)
BEGIN
	RAISERROR('CheckJobObjectFromMonitoringPolicy: Failed to delete from JobObject, KSName = %s', 18,-1, @ksname)
	RETURN -1
END
IF EXISTS (
	SELECT VH.* 
	 FROM #tmp_ViewHierarchy VH, #otID OT
	  WHERE VH.RootMachineObjID = @machobjid
	  AND VH.TypeID = OT.TypeID
          AND ((VH.Platform & OT.Platform) <> 0 OR OT.Platform = -1) 
	)
	RETURN 1
ELSE
	RETURN 0


IF (@@ERROR<>0)
BEGIN
	RAISERROR('CheckJobObjectFromMonitoringPolicy: Failed to check for existenct from #tmp_ViewHierarchy for KSName = %s', 18,-1, @ksname)
	RETURN -1
END


GO


