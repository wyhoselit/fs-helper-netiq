IF OBJECT_ID ( 'dbo.QDW_UpdateServerGroupTable', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[QDW_UpdateServerGroupTable]
GO


CREATE PROCEDURE [dbo].[QDW_UpdateServerGroupTable]
WITH ENCRYPTION
AS
DELETE dbo.QDW_ServerGroupTable

DECLARE @modtime int, @modtime2 int
SELECT @modtime = MAX(ins_upt) FROM dbo.modtime WHERE tabid in (3,6)  
SELECT @modtime2 = MAX(del) FROM dbo.modtime WHERE tabid in (3,6) 
IF (@modtime<@modtime2)
	SELECT @modtime = @modtime2
IF (SELECT EndModTime FROM dbo.QDW_DTSModTime WHERE tabid = 885) >= @modtime 
	RETURN 0


UPDATE dbo.QDW_DTSModTime SET EndModTime = @modtime WHERE tabid = 885


declare @viewid int, @viewRootObjID int, @counter int, @groupID int, @counter2 int
declare @viewname varchar(255), @groupname varchar(255), @sitename varchar(255)
CREATE  TABLE #tmp1
(ViewID	int, ViewName varchar(255), SiteName varchar(255))
CREATE  TABLE #tmp2
(ObjID	int, TypeID int, MachineName varchar(255) NULL)
CREATE  TABLE #tmp1a
(ViewID int, ViewName varchar(255), SiteID int, SiteName varchar(255))
CREATE  TABLE #tmp2a
(ObjID	int, TypeID int, GroupName varchar(255) NULL)
CREATE  TABLE #tmp3a
(ObjID	int, TypeID int, GroupName varchar(255), MachineName varchar(255) NULL)
CREATE 	TABLE #machinetable
(MachineName varchar(255))

SELECT @sitename = MachineName 
 FROM dbo.Version 
  WHERE Component = 'Repository'

INSERT #machinetable (MachineName) SELECT Name FROM dbo.Object WHERE (TypeID IN (SELECT TypeID From fnListAllMachineType(0)))

INSERT dbo.QDW_ServerGroupTable (SiteName, ViewName, GroupName, MachineName)
 SELECT 'ALL Site', 'ALL View', 'ALL Group', MachineName FROM #machinetable



INSERT #tmp1 (ViewID, ViewName, SiteName)
 SELECT DISTINCT A.ViewID, B.Name, @sitename
  FROM dbo.ViewHierarchy A, dbo.Views B
   WHERE A.ViewID = B.ViewID 

INSERT #tmp1a (ViewID, ViewName, SiteName)
 SELECT ViewID, ViewName, SiteName
  FROM #tmp1

DECLARE step_ViewSiteCursor CURSOR 
FOR	SELECT ViewID, ViewName, SiteName FROM #tmp1
OPEN	step_ViewSiteCursor
FETCH	NEXT FROM step_ViewSiteCursor INTO @viewid, @viewname, @sitename
WHILE	@@FETCH_STATUS = 0
BEGIN	
	SELECT	@viewRootObjID = ObjID FROM ViewHierarchy WHERE ParentObjID is NULL AND ViewID = @viewid 
	INSERT #tmp2 (ObjID, TypeID)
	 SELECT DISTINCT A.ObjID, A.TypeID FROM dbo.Object A, dbo.ViewHierarchy B 
	  WHERE A.ObjID = B.ObjID AND B.ParentObjID = @viewRootObjID

	SELECT	@counter = COUNT(*) FROM #tmp2 WHERE TypeID = 1
	WHILE (@counter > 0)
	BEGIN
		SET ROWCOUNT 1
		SELECT @groupID = ObjID FROM #tmp2 WHERE TypeID = 1
		SET ROWCOUNT 0
		DELETE #tmp2 WHERE ObjID = @groupID
		INSERT #tmp2 (ObjID, TypeID)
		 SELECT DISTINCT A.ObjID, A.TypeID 
		  FROM dbo.Object A, dbo.ViewHierarchy B
		   WHERE A.ObjID = B.ObjID 
		   AND B.ParentObjID = @groupID

		SELECT @counter = COUNT(*) FROM #tmp2 WHERE TypeID = 1
	END
	UPDATE #tmp2 
	 SET MachineName = C.Name
	  FROM #tmp2 A, dbo.Object B, dbo.Object C
	   WHERE A.ObjID = B.ObjID
	   AND B.RootMachineObjID = C.ObjID

	INSERT dbo.QDW_ServerGroupTable (SiteName, ViewName, GroupName, MachineName)
	 SELECT @sitename, @viewname, 'ALL Group', A.MachineName
	  FROM #machinetable A, #tmp2 B
	   WHERE A.MachineName = B.MachineName

	TRUNCATE TABLE #tmp2
	FETCH NEXT FROM step_ViewSiteCursor INTO @viewid, @viewname, @sitename
END
CLOSE	step_ViewSiteCursor
DEALLOCATE step_ViewSiteCursor

TRUNCATE TABLE #tmp2

DECLARE step_GroupViewSiteCursor CURSOR 
FOR	SELECT ViewID, ViewName, SiteName FROM #tmp1a
OPEN	step_GroupViewSiteCursor
FETCH	NEXT FROM step_GroupViewSiteCursor INTO @viewid, @viewname, @sitename
WHILE	@@FETCH_STATUS = 0
BEGIN	
	SELECT 	@viewRootObjID = ObjID FROM ViewHierarchy WHERE ParentObjID is NULL AND ViewID = @viewid 
	INSERT #tmp2 (ObjID, TypeID)
	 SELECT DISTINCT A.ObjID, A.TypeID 
	  FROM dbo.Object A, dbo.ViewHierarchy B 
	   WHERE A.ObjID = B.ObjID 
	   AND B.ParentObjID = @viewRootObjID AND A.TypeID = 1

	SELECT 	@counter = COUNT(*) FROM #tmp2 WHERE TypeID = 1
	WHILE (@counter > 0)
	BEGIN
		SET ROWCOUNT 1
		SELECT @groupID = ObjID FROM #tmp2 WHERE TypeID = 1
		SET ROWCOUNT 0
		INSERT #tmp2a SELECT * FROM #tmp2 WHERE ObjID = @groupID
		DELETE #tmp2 WHERE ObjID = @groupID
		INSERT #tmp2 (ObjID, TypeID)
		 SELECT DISTINCT A.ObjID, A.TypeID 
		  FROM dbo.Object A, dbo.ViewHierarchy B
		   WHERE A.ObjID = B.ObjID 
		   AND B.ParentObjID = @groupID
		   AND A.TypeID = 1
		SELECT 	@counter = COUNT(*) FROM #tmp2 WHERE TypeID = 1
	END
	TRUNCATE TABLE #tmp2
	UPDATE #tmp2a
	 SET GroupName = B.Name
	  FROM #tmp2a A, dbo.Object B
	   WHERE A.ObjID = B.ObjID
	
	INSERT #tmp3a (GroupName, MachineName)
	 SELECT DISTINCT A.GroupName, C.Name
	  FROM #tmp2a A, dbo.Object B, dbo.Object C, dbo.ViewHierarchy D
	   WHERE A.ObjID = D.ParentObjID
	   AND D.ObjID = B.ObjID
	   AND B.RootMachineObjID = C.ObjID
	
	INSERT dbo.QDW_ServerGroupTable (SiteName, ViewName, GroupName, MachineName)
	 SELECT @sitename, @viewname, B.GroupName, A.MachineName 
	  FROM #machinetable A, #tmp3a B
	   WHERE A.MachineName = B.MachineName

	TRUNCATE TABLE #tmp2
	TRUNCATE TABLE #tmp2a
	TRUNCATE TABLE #tmp3a
	FETCH NEXT FROM step_GroupViewSiteCursor INTO @viewid, @viewname, @sitename
END
CLOSE	step_GroupViewSiteCursor
DEALLOCATE step_GroupViewSiteCursor


GO


