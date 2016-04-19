IF OBJECT_ID ( 'dbo.WebFetchAncestorGroups', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[WebFetchAncestorGroups]
GO




CREATE PROCEDURE [dbo].[WebFetchAncestorGroups]
	@viewid int,
	@ancestorid uniqueidentifier
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @objectstoprocesscnt int 
DECLARE @mt int
EXEC master..nq_time @mt output
CREATE TABLE #objectstoprocess(ObjID int) 
CREATE TABLE #parentgroups(ObjID int) 
CREATE TABLE #ancestorgroups(ObjID int) 
INSERT INTO #objectstoprocess(ObjID)
  SELECT ObjID
  FROM tmp_WebAncestorGroups(NOLOCK)
  WHERE AncestorID = @ancestorid
INSERT into #parentgroups 
  select SrvObjID 
  from ViewServerObject v 
  where v.ViewID = @viewid 
    AND ((v.MachObjID IS NULL AND v.SrvObjID in (select ObjID from #objectstoprocess)) 
      OR (v.MachObjID in (select ObjID from #objectstoprocess))) 
TRUNCATE TABLE #objectstoprocess 
INSERT into #objectstoprocess 
  select ObjID FROM #parentgroups 
TRUNCATE TABLE #parentgroups 
INSERT INTO #parentgroups 
  select o.ObjID 
  from #objectstoprocess o, Object b 
  where b.ObjID = o.ObjID 
    and b.TypeID = 1 
SELECT @objectstoprocesscnt = COUNT(*) FROM #objectstoprocess 
WHILE (@objectstoprocesscnt > 0) 
BEGIN 
  INSERT INTO #parentgroups(ObjID) 
  SELECT DISTINCT(v.ParentObjID) 
  FROM ViewHierarchy v(NOLOCK), #objectstoprocess o, Object b (NOLOCK)
  WHERE v.ViewID = @viewid 
    AND o.ObjID = v.ObjID 
    AND v.ParentObjID IS NOT NULL 
    AND v.ParentObjID = b.ObjID 
    AND b.TypeID = 1 
    AND v.ParentObjID not in 
     (SELECT ObjID 
      FROM #ancestorgroups) 
  INSERT INTO #ancestorgroups(ObjID) 
  SELECT ObjID 
  FROM #parentgroups 
  TRUNCATE TABLE #objectstoprocess 
  INSERT INTO #objectstoprocess 
    SELECT ObjID FROM #parentgroups 
  TRUNCATE TABLE #parentgroups 
  SELECT @objectstoprocesscnt = COUNT(*) 
  FROM #objectstoprocess 
END 
DELETE FROM #ancestorgroups 
WHERE ObjID in 
 (SELECT v.ObjID 
  FROM ViewHierarchy v (NOLOCK)
  WHERE v.ViewID = @viewid 
    and v.ParentObjID IS NULL) 
DELETE FROM tmp_WebAncestorGroups
  WHERE AncestorID = @ancestorid

DELETE FROM tmp_WebAncestorGroups
  WHERE ModificationTime < @mt - 86400
SELECT distinct(ObjID) 
FROM #ancestorgroups 
RETURN 0 



GO


