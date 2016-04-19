IF OBJECT_ID ( 'dbo.FetchDescendantObjGrp', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchDescendantObjGrp]
GO


CREATE PROCEDURE [dbo].[FetchDescendantObjGrp]
	@objid int
WITH ENCRYPTION
AS
SET NOCOUNT ON




DECLARE @mt INT, @alevel INT, @rootobjid INT, @viewid INT, @typeid INT
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchDescendantObjGrp', @pidx output, @stime output

CREATE TABLE #T (objid INT)
CREATE TABLE #R (objid INT, alevel INT)
CREATE TABLE #S (objid INT, parentobjid INT, objname varchar (128))

SELECT @typeid = TypeID FROM dbo.ObjectType  WHERE Name = 'NT_GenericFolder'
SELECT @viewid = ViewID FROM dbo.ViewHierarchy (NOLOCK)  WHERE ObjID = @objid


INSERT INTO #S (objid, parentobjid, objname)
  SELECT V.ObjID, V.ParentObjID, O.Name FROM dbo.ViewHierarchy V, dbo.Object O
  WHERE V.ViewID = @viewid AND (V.ObjID = O.ObjID) AND O.TypeID = @typeid
  AND O.Status & 0x08000000<>0x08000000
IF (@@ERROR <> 0)
BEGIN
  RAISERROR('FetchDescendantObjGrp: failed to insert #S, objid %d', 18, -1, @objid) 
  exec master..nqp_sp_error @pidx
  RETURN -1 
END

SELECT @alevel = 1          
SELECT @rootobjid = @objid  

INSERT INTO #R VALUES (@objid, @alevel)
WHILE (@alevel > 0) 
BEGIN
  IF EXISTS (SELECT * FROM #R WHERE #R.alevel = @alevel) 
  BEGIN
	
        
	SET ROWCOUNT 1
        SELECT @objid = objid FROM #R
	  WHERE #R.alevel = @alevel
	SET ROWCOUNT 0

	DELETE FROM #R
		WHERE alevel = @alevel AND objid = @objid

	IF (@objid <> @rootobjid)
		
		INSERT INTO #T VALUES (@objid)
  
        
	INSERT INTO #R
		SELECT objid, @alevel+1
		FROM #S
		WHERE parentobjid = @objid

	IF (@@ROWCOUNT > 0)
		
		SELECT @alevel = @alevel + 1
  END
  ELSE
	
	SELECT @alevel = @alevel - 1
END

SELECT #S.objid, #S.objname FROM #T, #S 
  WHERE #S.objid = #T.objid ORDER BY #S.objid

DROP TABLE #R
DROP TABLE #T
DROP TABLE #S
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


