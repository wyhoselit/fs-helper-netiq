IF OBJECT_ID ( 'dbo.WebFetchMachinesInGroup', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[WebFetchMachinesInGroup]
GO





CREATE PROCEDURE [dbo].[WebFetchMachinesInGroup]
	@objid int

WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @parentcnt int
CREATE TABLE #tmp_Servers(ObjID int)
CREATE TABLE #tmp_Groups(ObjID int)
CREATE TABLE #tmp_NewGroups(ObjID int)
INSERT INTO #tmp_Groups(ObjID) VALUES (@objid)
SELECT @parentcnt = COUNT(*) FROM #tmp_Groups
WHILE (@parentcnt > 0)
BEGIN
  INSERT #tmp_Servers(ObjID)
    SELECT o.ObjID 
      FROM dbo.Object o (NOLOCK), dbo.ViewHierarchy v (NOLOCK), #tmp_Groups g
      WHERE v.ParentObjID = g.ObjID 
      AND o.ObjID = v.ObjID
      AND o.TypeID <> 1
  INSERT #tmp_NewGroups(ObjID)
    SELECT o.ObjID
      FROM dbo.Object o (NOLOCK), dbo.ViewHierarchy v (NOLOCK), #tmp_Groups g
      WHERE v.ParentObjID = g.ObjID 
      AND o.ObjID = v.ObjID
      AND o.TypeID = 1
  TRUNCATE TABLE #tmp_Groups
  INSERT INTO #tmp_Groups(ObjID)
    SELECT ObjID
      FROM #tmp_NewGroups
  TRUNCATE TABLE #tmp_NewGroups
  SELECT @parentcnt = COUNT(*) FROM #tmp_Groups
END
SELECT o.ObjID, o.Name from dbo.Object o, #tmp_Servers s
  where o.ObjID = s.ObjID
RETURN 0


GO


