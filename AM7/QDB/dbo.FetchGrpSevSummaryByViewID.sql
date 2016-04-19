IF OBJECT_ID ( 'dbo.FetchGrpSevSummaryByViewID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchGrpSevSummaryByViewID]
GO


CREATE PROCEDURE [dbo].[FetchGrpSevSummaryByViewID]
	@viewid int ,
	@rootsrvobjid int,
	@sqlclause varchar(5000) = '',
	@orderby varchar(100) = ''
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @rc int, @parentcnt int
DECLARE @c1min int, @c1max int, @c2min int, @c2max int, @c3min int, @c3max int, @c4min int, @c4max int
DECLARE @fromflatlistclause varchar(100)
DECLARE @flatlistclause varchar(1000)
DECLARE @srvMatchMachCount int
DECLARE @srvNotMatchMachCount int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchGrpSevSummaryByViewID', @pidx output, @stime output

IF (@rootsrvobjid <= 0)
BEGIN
SELECT @fromflatlistclause = ' , Object P '
SELECT @flatlistclause = '
and O.ObjID = O.RootSrvObjID
and V.ParentObjID = P.ObjID
and P.TypeID = 1
and O.TypeID != 1
'
END
ELSE
BEGIN
SELECT @fromflatlistclause = ''
SELECT @flatlistclause = '
and V.ParentObjID=' + CONVERT(varchar(10), @rootsrvobjid)
END
EXEC @rc = dbo.GetGlobalSeverity @c1min out,@c1max out, @c2min out, @c2max out, @c3min out,@c3max out, @c4min out, @c4max out
IF (@rc <> 0)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('GetGlobalSeverity: failed to get all severity level preferences, viewid: %s',18,-1, @viewid)
  RETURN -1
END

CREATE TABLE #p2c(parent int, child int)
CREATE TABLE #plist(parent int)
CREATE TABLE #tmpcomp(parent int, child int)


IF @rootsrvobjid >= 0
BEGIN

INSERT INTO #p2c(parent, child)
SELECT DISTINCT O.ObjID, O.ObjID
FROM Object AS O 
     full outer join dbo.ViewHierarchy AS V on (O.ObjID=V.ObjID)
     where V.ViewID=@viewid and V.ParentObjID=@rootsrvobjid and O.Status & 0x08000000<>0x08000000
END
ELSE
BEGIN

INSERT INTO #p2c(parent, child)
  select v.ObjID, v.ObjID
  from ViewHierarchy v, Object p, Object o
  where v.ParentObjID = p.ObjID
    and v.ObjID = o.ObjID
    and o.TypeID <> 1
    and v.ViewID = @viewid
    and p.TypeID = 1
   and v.Status & 0x8000000 = 0
END

INSERT INTO #plist(parent)
SELECT DISTINCT ObjID
FROM Object O, #p2c T
WHERE O.ObjID = T.child AND O.TypeID = 1

SELECT @parentcnt = COUNT(parent) 
  FROM #plist



WHILE (@parentcnt > 0) 
BEGIN
  TRUNCATE TABLE #tmpcomp
  INSERT INTO #tmpcomp(parent, child)
  SELECT T1.parent, V.ObjID
    FROM Object O, #p2c T1, #plist T2, ViewHierarchy V
    WHERE O.ObjID = V.ObjID AND O.Status & 0x08000000 = 0 AND
         V.ParentObjID = T2.parent AND T1.child = T2.parent AND
         V.ViewID = @viewid

  DELETE #p2c
    FROM #p2c T, Object O
    WHERE T.child = O.ObjID AND O.TypeID = 1

  INSERT INTO #p2c(parent, child)
  SELECT *
    FROM #tmpcomp

  TRUNCATE TABLE #plist
  INSERT INTO #plist(parent)
  SELECT DISTINCT ObjID
    FROM Object O, #p2c T
    WHERE O.ObjID = T.child AND O.TypeID = 1

  SELECT @parentcnt = COUNT(parent) 
    FROM #plist
END

DELETE #p2c
  FROM #p2c T, Object O
  WHERE T.child = O.ObjID AND O.TypeID = 1

select @srvMatchMachCount = COUNT(*) FROM ViewServerObject v
    WHERE v.ViewID = @viewid
    AND v.SrvObjID = v.MachObjID

select @srvNotMatchMachCount = COUNT(*) FROM ViewServerObject v
    WHERE v.ViewID = @viewid
    AND v.SrvObjID != v.MachObjID

CREATE TABLE #tmp1 (RootSrvObjID int, TotSevere int, TotWarning int, TotInformation int, TotDiagnostic int)


IF @srvMatchMachCount > 0 and @srvNotMatchMachCount > 0
BEGIN
	INSERT INTO #tmp1 (RootSrvObjID, TotSevere, TotWarning, TotInformation, TotDiagnostic)
	  (SELECT O.RootMachineObjID,
	       SUM(CASE WHEN SeverityLevel BETWEEN @c1min AND @c1max THEN SeverityCount ELSE 0 END),
	       SUM(CASE WHEN SeverityLevel BETWEEN @c2min AND @c2max THEN SeverityCount ELSE 0 END),
	       SUM(CASE WHEN SeverityLevel BETWEEN @c3min AND @c3max THEN SeverityCount ELSE 0 END),
	       SUM(CASE WHEN SeverityLevel BETWEEN @c4min AND @c4max THEN SeverityCount ELSE 0 END)
	       FROM dbo.PortalSeverityEventSummary P (NOLOCK), dbo.Object O
		WHERE P.RootSrvObjID = O.ObjID	GROUP BY O.RootMachineObjID 

		)
END
ELSE
BEGIN
	INSERT INTO #tmp1 (RootSrvObjID, TotSevere, TotWarning, TotInformation, TotDiagnostic)
	  (SELECT P.RootSrvObjID,
	       SUM(CASE WHEN SeverityLevel BETWEEN @c1min AND @c1max THEN SeverityCount ELSE 0 END),
	       SUM(CASE WHEN SeverityLevel BETWEEN @c2min AND @c2max THEN SeverityCount ELSE 0 END),
	       SUM(CASE WHEN SeverityLevel BETWEEN @c3min AND @c3max THEN SeverityCount ELSE 0 END),
	       SUM(CASE WHEN SeverityLevel BETWEEN @c4min AND @c4max THEN SeverityCount ELSE 0 END)
	       FROM dbo.PortalSeverityEventSummary P (NOLOCK), dbo.Object O
		WHERE P.RootSrvObjID = O.ObjID	GROUP BY P.RootSrvObjID 
		)
END

CREATE TABLE #tmp2 (RootSrvObjID int, TotSevere int, TotWarning int, TotInformation int, TotDiagnostic int)

INSERT INTO #tmp2 (RootSrvObjID, TotSevere, TotWarning, TotInformation, TotDiagnostic)
SELECT X.parent, SUM(Y.TotSevere), SUM(Y.TotWarning), SUM(TotInformation), SUM(TotDiagnostic)
  FROM #p2c X, #tmp1 Y
 WHERE X.child = Y.RootSrvObjID
 GROUP BY X.parent

SELECT @sqlclause = '
SELECT DISTINCT O.ObjID, "Discovered"=CASE WHEN W.ParentObjID IS NULL THEN 0 ELSE 1 END,
O.RootSrvObjID, O.Name, O.TypeID, O.RootMachineObjID, O.Status, 
O.C1EventCount, O.C2EventCount, O.C3EventCount, O.C4EventCount, O.JobCount, O.ModificationTime,
O.RootMachineObjID, O.String1, 
"TotSevere" = ISNULL(TotSevere, 0), "TotWarning" = ISNULL(TotWarning, 0), 
"TotInformation" = ISNULL(TotInformation, 0), "TotDiagnostic" = ISNULL(TotDiagnostic, 0),
"TotOpenEvt" = ISNULL(TotSevere + TotWarning + TotInformation + TotDiagnostic, 0)
FROM Object O
	LEFT JOIN dbo.ViewHierarchy AS W
	ON O.ObjID = W.ParentObjID
	LEFT JOIN #tmp2 T
	ON O.ObjID = T.RootSrvObjID
	FULL OUTER JOIN dbo.ViewHierarchy AS V 
	ON (O.ObjID=V.ObjID)
' + @fromflatlistclause + '
WHERE V.ViewID=' + CONVERT(varchar(10), @viewid) + '
' + @flatlistclause + ' 
  and O.Status & 0x08000000=0 and V.Status & 0x08000000<>0x08000000
' + @sqlclause + '
' + @orderby

EXEC (@sqlclause)

IF (@@ERROR<>0)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('FetchSevEvtSummaryByViewID: invalid viewid [%d]',18,-1,@viewid)
  RETURN -1
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


