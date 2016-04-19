IF OBJECT_ID ( 'dbo.FetchDescendantMachGrp', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchDescendantMachGrp]
GO


CREATE PROCEDURE [dbo].[FetchDescendantMachGrp]
	@viewid int
WITH ENCRYPTION
AS
SET NOCOUNT ON




DECLARE @mt INT, @alevel INT, @objid INT, @rootviewid INT, @typeid INT,
		@status INT, @generic_typeid INT, @machine_typeid INT
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchDescendantMachGrp', @pidx output, @stime output


CREATE TABLE #T (objid INT, typeid INT, status INT)
CREATE TABLE #R (objid INT, typeid INT, alevel INT, status INT)
CREATE TABLE #S (objid INT, typeid INT, status INT)
CREATE TABLE #M (objid INT, parentobjid INT, objname VARCHAR(128), typeid INT, status INT)



SELECT @generic_typeid = TypeID FROM dbo.ObjectType  WHERE Name = 'NT_GenericFolder'
SELECT @machine_typeid = TypeID FROM dbo.ObjectType  WHERE Name = 'NT_MachineFolder'


INSERT INTO #M (objid, parentobjid, objname, typeid, status)
  SELECT V.ObjID, V.ParentObjID, O.Name, O.TypeID, O.Status
   FROM dbo.ViewHierarchy V, dbo.Object O
  WHERE V.ViewID = @viewid  AND (V.ObjID = O.ObjID) 
  AND O.Status & 0x08000000<>0x08000000
IF (@@ERROR <> 0)
BEGIN
  RAISERROR('FetchDescendantMachGrp: failed to insert #M, viewid %d', 18, -1, @viewid) 
  exec master..nqp_sp_error @pidx
  RETURN -1 
END


SELECT @alevel = 1          
SELECT @rootviewid = @viewid  

INSERT INTO #T
SELECT O.ObjID, O.TypeID, O.Status
FROM dbo.ViewHierarchy V (NOLOCK), dbo.Object O (NOLOCK)
WHERE V.ViewID = @viewid AND V.ObjID = O.ObjID AND (V.ParentObjID IS NULL)
IF (@@ERROR <> 0)
BEGIN
  RAISERROR('FetchDescendantMachGrp: failed to insert #T, viewid %d', 18, -1, @viewid) 
  exec master..nqp_sp_error @pidx
  RETURN -1 
END

INSERT INTO #R 
SELECT objid, typeid, @alevel, status FROM #T 

WHILE (@alevel > 0) 
BEGIN
  IF EXISTS (SELECT * FROM #R WHERE #R.alevel = @alevel) 
  BEGIN
	
        
	SET ROWCOUNT 1
        SELECT @objid = objid, @typeid = typeid, @status = status FROM #R
	  WHERE #R.alevel = @alevel
	SET ROWCOUNT 0
        DELETE FROM #R
          WHERE alevel = @alevel AND objid = @objid

	   
	IF (@objid <> 1)
		INSERT INTO #T VALUES (@objid, @typeid, @status)
  
        
        INSERT INTO #R
          SELECT #M.objid, #M.typeid, @alevel+1, #M.status
          FROM  #M
          WHERE #M.parentobjid = @objid 

        IF (@@ROWCOUNT > 0)
           
           SELECT @alevel = @alevel + 1
  END
  ELSE
  BEGIN
	INSERT INTO #S SELECT * from #T
	
	UPDATE #T
		SET #T.typeid = @machine_typeid
		FROM #M, #S
		WHERE (#T.objid = #M.parentobjid) AND (#S.objid = #M.objid) AND 
		(#S.typeid <> @generic_typeid) AND #S.status & 0x08000000 <> 0x08000000 

        DELETE #S
	
	SELECT @alevel = @alevel - 1
  END
END

SELECT #M.objid, #M.objname 
  FROM #T, #M
  WHERE #T.typeid = @machine_typeid AND (#T.objid = #M.objid) AND 
  (#M.objid <> 1) AND (#M.typeid = @generic_typeid )
  AND (#M.parentobjid IS NOT NULL)
  ORDER BY #M.objid

DROP TABLE #R
DROP TABLE #T
DROP TABLE #S
DROP TABLE #M
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


