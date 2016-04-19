IF OBJECT_ID ( 'dbo.FetchViewSrvObject', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchViewSrvObject]
GO


CREATE PROCEDURE [dbo].[FetchViewSrvObject]
	@mode int,	
	@viewid int, 
	@modifiedtime int
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @stime int, @pidx int, @rc int

exec master..nqp_sp_try 'FetchViewSrvObject', @pidx output, @stime output

IF (@mode = 0)
BEGIN
	IF (@modifiedtime < (SELECT ins_upt FROM dbo.modtime (NOLOCK) WHERE tabid=3))
		SELECT @rc = 1+COUNT(SrvObjID) FROM dbo.ViewServerObject (NOLOCK) WHERE ViewID=@viewid AND Status&0x08000000=0	
	ELSE
		SELECT @rc = 0
	exec master..nqp_sp_done @pidx, @stime
	RETURN @rc
END

CREATE TABLE #o (objid int, rootmachineobjid int null, c1eventcount int, c2eventcount int, c3eventcount int, c4eventcount int, jobcount int, parentobjid int null, iconid int null)


INSERT #o (objid, rootmachineobjid, c1eventcount, c2eventcount, c3eventcount, c4eventcount, jobcount)
	SELECT ObjID, NULL, 0, 0, 0, 0, 0
	FROM dbo.ViewHierarchy
	WHERE ViewID=@viewid AND ParentObjID IS NULL AND Status&0x08000000=0

INSERT #o (objid, rootmachineobjid, c1eventcount, c2eventcount, c3eventcount, c4eventcount, jobcount)
	SELECT SrvObjID, MachObjID, 0, 0, 0, 0, 0
	FROM dbo.ViewServerObject (NOLOCK)
	WHERE ViewID=@viewid AND Status&0x08000000=0

UPDATE #o
	SET #o.parentobjid = V.ParentObjID,
	#o.iconid = V.IconID
	FROM dbo.ViewHierarchy V
	WHERE V.ViewID=@viewid
	AND #o.objid=V.ObjID
	AND V.Status&0x08000000=0 

UPDATE #o
	SET c1eventcount=e1,
		c2eventcount=e2,
		c3eventcount=e3,
		c4eventcount=e4,
		jobcount=jobcnt
	FROM (SELECT O.RootSrvObjID, SUM(O.C1EventCount), SUM(O.C2EventCount), SUM(O.C3EventCount), SUM(O.C4EventCount), SUM(O.JobCount)
		FROM dbo.Object O (NOLOCK), #o
		WHERE O.RootSrvObjID = #o.objid
		AND #o.rootmachineobjid IS NOT NULL		
		AND O.Status&0x08000000=0
		GROUP BY O.RootSrvObjID
	) AS A (objid,e1,e2,e3,e4,jobcnt)
	WHERE #o.objid = A.objid

IF EXISTS (SELECT objid FROM #o WHERE objid=rootmachineobjid)
	UPDATE #o
		SET c1eventcount=e1,
			c2eventcount=e2,
			c3eventcount=e3,
			c4eventcount=e4,
			jobcount=jobcnt
		FROM (SELECT rootmachineobjid, SUM(c1eventcount), SUM(c2eventcount), SUM(c3eventcount), SUM(c4eventcount), SUM(jobcount)
			FROM #o
			WHERE #o.rootmachineobjid IS NOT NULL		
			GROUP BY rootmachineobjid
		) AS A (objid,e1,e2,e3,e4,jobcnt)
		WHERE #o.objid = A.objid

SELECT V.objid, V.parentobjid, O.TypeID, V.iconid,
	V.c1eventcount, V.c2eventcount, V.c3eventcount, V.c4eventcount,
	V.jobcount, V.rootmachineobjid, O.Status, O.ModificationTime,
	CASE M.VersID WHEN NULL THEN 0 ELSE M.VersID END VersID, V.objid, O.Name,
        Header1,String1,Header2,String2,Header3,String3,Header4,String4,
	Header5,String5,Header6,String6,Header7,String7,Header8,String8
	, dbo.GetAgentVersionByMachineObjID (V.rootmachineobjid)  
	FROM	#o V,dbo.Object O WITH(NOLOCK,index=1)
			LEFT OUTER JOIN dbo.MCVersLang M (NOLOCK)
			ON O.RootMachineObjID = M.MCMachineObjID, dbo.ObjectType T (NOLOCK)
	WHERE V.objid = O.ObjID
	AND O.TypeID = T.TypeID
	AND O.Status & 0x08000000 = 0
	ORDER BY V.objid

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


