IF OBJECT_ID ( 'dbo.NetIQrpModuleUsage', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[NetIQrpModuleUsage]
GO


CREATE PROCEDURE [dbo].[NetIQrpModuleUsage]
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @qty int,@numserver int,@rootsrvobjid int,
        @eventid int,@now int,@occurrence int,@parenteventid int,
		@machobjid int, @stime int,@pidx int,@agtmsg varchar(4000),
		@viewname varchar(20),@typename varchar(40),@displayname varchar(255),
		@eventmsg varchar(255),@objname varchar(128),@rc int, @severity int,
		@prev_displayname varchar(255)
DECLARE @unixLicID int
DECLARE @error int, @rowcount int, @id int
DECLARE @w_id int, @w_viewname varchar(128), @w_qty int
DECLARE @w_id2 int, @w_qty2 int


CREATE TABLE #ServerByComponent (
	RootSrvObjID int NULL,
	ViewName varchar(20) NULL,
	DisplayName varchar(255) NULL,
	LicenseID int NULL,
	ProductType varchar(128) NULL,
	NumServer int NULL,
	Status int NOT NULL DEFAULT (0),
	MachineObjID int NULL
)
CREATE TABLE #LicenseUsed (
	ViewName varchar(20) NULL,
	LicenseID int NULL,
	LicenseUsed int NOT NULL DEFAULT (0),
	RegularLicense int NOT NULL DEFAULT(0),
	BundledLicense int NOT NULL DEFAULT(0),
	LicenseNeed int NOT NULL DEFAULT(0)
)
INSERT INTO #ServerByComponent (RootSrvObjID, ViewName, MachineObjID)
 SELECT DISTINCT E.RootSrvObjID,
	CASE WHEN T.ComponentID = 0 THEN
		(CASE WHEN T.Name = 'UNIX_MachineFolder'
			THEN 'UNIX'
			ELSE 'NT'
		END)
	ELSE C.Name END	
	, J.MachineObjID
  FROM dbo.Job J (NOLOCK), dbo.JobObject E (NOLOCK), 
       dbo.Object O (NOLOCK), dbo.ObjectType T (NOLOCK),
       dbo.Component C (NOLOCK)
   WHERE J.JobID = E.JobID
    AND   E.TargetObjID = O.ObjID
    AND   O.TypeID = T.TypeID
    AND   T.ComponentID = C.ComponentID
    AND   E.Status & 0x08000000 = 0
    AND   J.Status&0x1 = 1
    AND   J.Status & 0x08000000 = 0
    AND   O.Status & 0x08000000 = 0
    AND   UPPER(J.KSName) NOT LIKE '%DISCOVERY_%' 



IF (@@error<>0)
BEGIN
	RAISERROR('NetIQrpModuleUsage: failed retrieve servers that are running jobs', 18,-1)
	RETURN -1
END


UPDATE #ServerByComponent
	SET ViewName = 'BackupExec'
	WHERE ViewName = 'BKUPEXEC'
UPDATE #ServerByComponent
	SET ViewName = 'Netfinity'
	WHERE ViewName = 'NETFIN'
UPDATE #ServerByComponent
	SET ViewName = 'ServerView'
	WHERE ViewName = 'SIEMENS'


DELETE #ServerByComponent
 WHERE UPPER(ViewName) NOT IN (SELECT UPPER(viewname) FROM dbo.licensesum  (NOLOCK) WHERE viewname IS NOT NULL)
IF (@@ERROR<>0)
BEGIN
	RAISERROR('NetIQrpModuleUsage: failed to delete unlicenseable Server views from #ServerByComponent', 18,-1)
	RETURN -1
END
DECLARE licid_cursor CURSOR FOR 
	SELECT RootSrvObjID, ViewName FROM #ServerByComponent
OPEN licid_cursor
IF (@@ERROR<>0)
BEGIN
	RAISERROR('NetIQrpModuleUsage: failed to open licid_cursor', 18,-1)
	RETURN -1
END
FETCH NEXT FROM licid_cursor INTO @rootsrvobjid, @viewname
WHILE (@@FETCH_STATUS=0)
BEGIN
	SET @id = -1
	EXEC @rc = dbo.GetLicenseIDForRootServerView @viewname, 0 , @rootsrvobjid, @id output
	IF (@@ERROR<>0) OR (@rc<>0) OR (@id= -1)
	BEGIN
		DEALLOCATE licid_cursor	
		RAISERROR('NetIQrpModuleUsage: error executing GetLicenseIDFromRootServerObjID for rootserverobjid : %d',18,-1, @rootsrvobjid) 
		RETURN -1
	END
	UPDATE #ServerByComponent
	 SET LicenseID = @id
	  WHERE ViewName = @viewname
	  AND RootSrvObjID = @rootsrvobjid 
	IF (@@ERROR<>0)
	BEGIN
		DEALLOCATE licid_cursor	
		RAISERROR('NetIQrpModuleUsage: error updating #ServerByComponent for rootserverobjid : %d',18,-1, @rootsrvobjid) 
		RETURN -1
	END
	FETCH NEXT FROM licid_cursor INTO @rootsrvobjid, @viewname
END
DEALLOCATE licid_cursor

UPDATE #ServerByComponent
 SET DisplayName = B.displayname
  FROM #ServerByComponent A, dbo.licensesum B (NOLOCK)
   WHERE A.LicenseID = B.id
IF (@@ERROR<>0)
BEGIN
	RAISERROR('NetIQrpModuleUsage: error updating #ServerByComponent with DisplayName ',18,-1) 
	RETURN -1
END



SELECT 	ViewName as [View Name]
	, DisplayName as [Module Name]
	, COUNT(DISTINCT(MachineObjID)) [# of Modules Licenses Needed]
	, CAST (COUNT(DISTINCT(RootSrvObjID)) as varchar) +
	' ' + ViewName + ' Server running on '+
	  CAST (COUNT(DISTINCT(MachineObjID)) as varchar) +
	' machine(s).' AS [Comment]
FROM #ServerByComponent
GROUP BY ViewName, DisplayName	

RETURN 0


GO


