IF OBJECT_ID ( 'dbo.ViewSrvObjDiff', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[ViewSrvObjDiff]
GO


CREATE PROCEDURE [dbo].[ViewSrvObjDiff]
	@srcviewid int,
	@dstviewid int,
	@rootobjid int
WITH ENCRYPTION
AS


DECLARE @iter int, @objid int, @rootsrvobjid int, @rootmachineobjid int

SELECT @rootmachineobjid=RootMachineObjID, @rootsrvobjid = RootSrvObjID FROM dbo.Object (NOLOCK) WHERE ObjID = @rootobjid AND Status&0x08000000=0
IF (@@ROWCOUNT <> 1 OR @@ERROR <> 0)
BEGIN
	RAISERROR('ViewSrvObjDiff: invalid objid %d', 18,-1,@rootobjid)
	RETURN -1
END

IF (@rootmachineobjid IS NULL)
BEGIN
	
	RAISERROR('ViewSrvObjDiff: objid %d is server group obj',18,-1,@objid)
	RETURN -1
END

IF NOT EXISTS (SELECT ViewID FROM dbo.ViewHierarchy (NOLOCK) WHERE ViewID=@srcviewid AND ObjID=@rootobjid AND Status&0x08000000=0)
BEGIN
	RAISERROR('ViewSrvObjDiff: invalid srcview or objid not in srcview, srcviewid %d, objid %d',18,-1,@srcviewid,@rootobjid)
	RETURN -1
END

IF NOT EXISTS (SELECT ViewID FROM dbo.ViewHierarchy (NOLOCK) WHERE ViewID=@dstviewid AND ObjID=@rootobjid AND Status&0x08000000=0)
BEGIN
	RAISERROR('ViewSrvObjDiff: invalid dstview or objid not in dstview, dstviewid %d, objid %d',18,-1,@dstviewid,@rootobjid)
	RETURN -1
END

CREATE TABLE #n (objid int, status int null)
IF (@@ERROR<>0)
BEGIN
	RAISERROR('ViewSrvObjDiff: failed to create #n',18,-1)
	RETURN -1
END

CREATE TABLE #o (objid int)
IF (@@ERROR<>0)
BEGIN
	RAISERROR('ViewSrvObjDiff: failed to create #o',18,-1)
	RETURN -1
END

CREATE TABLE #t (objid int, lev int)
IF (@@ERROR<>0)
BEGIN
	RAISERROR('ViewSrvObjDiff: failed to create #t',18,-1)
	RETURN -1
END


INSERT #t (objid, lev) VALUES (@rootobjid, 1)
SELECT @iter = 1
WHILE (@iter > 0)
BEGIN
	IF EXISTS (SELECT objid FROM #t WHERE lev = @iter)
	BEGIN
		SELECT @objid = objid FROM #t WHERE lev = @iter
		INSERT #n (objid) VALUES (@objid)
		DELETE #t WHERE lev = @iter AND objid = @objid
		INSERT #t (objid, lev)
			SELECT ObjID, @iter+1
			FROM dbo.ViewHierarchy
			WHERE ParentObjID = @objid
			AND ViewID = @srcviewid
			AND Status&0x08000000=0
		IF (@@ROWCOUNT > 0)
			SELECT @iter = @iter + 1
	END
	ELSE
		SELECT @iter = @iter -1
END


TRUNCATE TABLE #t
INSERT #t (objid, lev) VALUES (@rootobjid, 1)
SELECT @iter = 1
WHILE (@iter > 0)
BEGIN
	IF EXISTS (SELECT objid FROM #t WHERE lev = @iter)
	BEGIN
		SELECT @objid = objid FROM #t WHERE lev = @iter
		INSERT #o (objid) VALUES (@objid)
		DELETE #t WHERE lev = @iter AND objid = @objid
		INSERT #t (objid, lev)
			SELECT ObjID, @iter+1
			FROM dbo.ViewHierarchy
			WHERE ParentObjID = @objid
			AND ViewID = @dstviewid
			AND Status&0x08000000=0
		IF (@@ROWCOUNT > 0)
			SELECT @iter = @iter + 1
	END
	ELSE
		SELECT @iter = @iter -1
END


DELETE #n FROM #o WHERE #n.objid = #o.objid


IF NOT EXISTS (SELECT objid FROM #n)
	RETURN 0




TRUNCATE TABLE #o
TRUNCATE TABLE #t
INSERT #t (objid, lev) SELECT objid, 1 FROM #n
SELECT @iter = 1
WHILE (@iter > 0)
BEGIN
	IF EXISTS (SELECT objid FROM #t WHERE lev = @iter)
	BEGIN
		SELECT @objid = objid FROM #t WHERE lev = @iter
		INSERT #o (objid) VALUES (@objid)
		DELETE #t WHERE lev = @iter AND objid = @objid
		INSERT #t (objid, lev)
			SELECT ObjID, @iter+1
			FROM dbo.ViewHierarchy
			WHERE ParentObjID = @objid
			AND ViewID = @srcviewid
			AND Status&0x08000000=0
		IF (@@ROWCOUNT > 0)
			SELECT @iter = @iter + 1
	END
	ELSE
		SELECT @iter = @iter -1
END





TRUNCATE TABLE #t
INSERT #t (objid, lev) SELECT DISTINCT objid, -1 FROM #n
SELECT @iter = -1
WHILE (@iter < 0)
BEGIN
	IF EXISTS (SELECT objid FROM #t WHERE lev = @iter)
	BEGIN
		SELECT @objid = objid FROM #t WHERE lev = @iter
		INSERT #o (objid) VALUES (@objid)
		DELETE #t WHERE lev = @iter AND objid = @objid
		IF (@objid <> @rootsrvobjid)
		BEGIN
			INSERT #t (objid, lev)
				SELECT ParentObjID, @iter-1
				FROM dbo.ViewHierarchy
				WHERE ObjID = @objid
				AND ViewID = @srcviewid
				AND Status&0x08000000=0
			IF (@@ROWCOUNT > 0)
				SELECT @iter = @iter - 1
		END
	END
	ELSE
		SELECT @iter = @iter + 1
END





INSERT #o (objid) SELECT objid FROM #n
TRUNCATE TABLE #n
INSERT #n (objid) SELECT DISTINCT objid FROM #o


IF NOT EXISTS (SELECT objid FROM #n WHERE objid=@rootsrvobjid)
BEGIN
	
	RAISERROR('ViewSrvObjDiff: #n should have rootsrvobjid %d, srcviewid %d, dstviewid %d',18,-1,@rootsrvobjid,@srcviewid,@dstviewid)
	RETURN -1
END

UPDATE #n SET status = 0


UPDATE #n
	SET status = 1
	FROM dbo.ViewHierarchy V (NOLOCK)
	WHERE #n.objid = V.ObjID
	AND V.ViewID = @srcviewid
	AND V.Status&0x08000000=0
	AND #n.objid NOT IN (
		SELECT ObjID
		FROM dbo.ViewHierarchy (NOLOCK)
		WHERE ViewID = @dstviewid
		AND Status&0x08000000=0)

SELECT V.ObjID, V.ParentObjID, O.TypeID, V.IconID, O.Name, #n.status
	FROM #n, dbo.Object O (NOLOCK), dbo.ViewHierarchy V (NOLOCK)
	WHERE #n.objid = O.ObjID
	AND O.Status&0x08000000 = 0
	AND V.ViewID = @srcviewid
	AND #n.objid = V.ObjID
	AND V.Status&0x08000000=0
	ORDER BY O.ObjID
RETURN 0


GO


