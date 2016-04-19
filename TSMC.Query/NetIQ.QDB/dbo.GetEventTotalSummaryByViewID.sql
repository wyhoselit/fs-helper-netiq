IF OBJECT_ID ( 'dbo.GetEventTotalSummaryByViewID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetEventTotalSummaryByViewID]
GO


CREATE PROCEDURE [dbo].[GetEventTotalSummaryByViewID]
	@viewid int ,
	@rootsrvobjid int,
	@totopenevent int output,
	@totackedevent int output,
	@totclosedevent int output,
	@totopensevere int output,
	@totopenwarning int output,
	@totopeninformation int output,
	@totopendiagnostic int output
WITH ENCRYPTION
AS
DECLARE @rc int, @pidx int, @stime int
DECLARE @c1min int, @c1max int, @c2min int, @c2max int, @c3min int, @c3max int, @c4min int, @c4max int
EXEC master..nqp_sp_try 'GetEventTotalSummaryByViewID', @pidx output, @stime output

IF (@rootsrvobjid IS NOT NULL)
BEGIN
  SELECT @totopenevent=ISNULL(opens, 0),
         @totackedevent=ISNULL(acks, 0),
         @totclosedevent=ISNULL(closes,0)
  FROM (
  SELECT sum(M.TotOpenEvent),
         sum(M.TotAckedEvent),
         sum(M.TotClosedEvent)
  FROM dbo.ViewServerObject V (NOLOCK),  dbo.PortalMasterEventSummary M (NOLOCK)
  WHERE V.ViewID = @viewid and V.SrvObjID = @rootsrvobjid AND V.SrvObjID = M.RootSrvObjID)
  AS T(opens, acks, closes)
END
ELSE
BEGIN
  SELECT @totopenevent=ISNULL(opens, 0),
         @totackedevent=ISNULL(acks, 0),
         @totclosedevent=ISNULL(closes,0)
  FROM (
  SELECT sum(M.TotOpenEvent),
         sum(M.TotAckedEvent),
         sum(M.TotClosedEvent)
  FROM dbo.ViewServerObject V (NOLOCK),  dbo.PortalMasterEventSummary M (NOLOCK)
  WHERE V.ViewID = @viewid AND V.SrvObjID = M.RootSrvObjID )
  AS T(opens, acks, closes)
END
IF (@@ROWCOUNT<>1)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('GetEventTotalSummaryByViewID: invalid viewid %d', 18, -1, @viewid)
  RETURN -1
END

EXEC @rc = dbo.GetGlobalSeverity @c1min out,@c1max out, @c2min out, @c2max out, @c3min out,@c3max out, @c4min out, @c4max out
IF (@rc <> 0)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('GetGlobalSeverity: failed to get all severity level preferences, viewid: %s',18,-1, @viewid)
  RETURN -1
END

IF (@rootsrvobjid IS NOT NULL)
BEGIN
  SELECT @totopensevere=T.openv, @totopenwarning=T.warning, @totopeninformation=T.info, @totopendiagnostic=T.diag
  FROM (SELECT
       SUM(CASE WHEN SeverityLevel BETWEEN @c1min AND @c1max THEN SeverityCount ELSE 0 END),
       SUM(CASE WHEN SeverityLevel BETWEEN @c2min AND @c2max THEN SeverityCount ELSE 0 END),
       SUM(CASE WHEN SeverityLevel BETWEEN @c3min AND @c3max THEN SeverityCount ELSE 0 END),
       SUM(CASE WHEN SeverityLevel BETWEEN @c4min AND @c4max THEN SeverityCount ELSE 0 END)
       FROM dbo.ViewServerObject V, dbo.PortalSeverityEventSummary S 
  WHERE V.ViewID = @viewid and V.SrvObjID = @rootsrvobjid AND V.SrvObjID = S.RootSrvObjID )
  as T(openv, warning, info, diag)
END
ELSE
BEGIN
  SELECT @totopensevere=T.openv, @totopenwarning=T.warning, @totopeninformation=T.info, @totopendiagnostic=T.diag
  FROM (SELECT 
       SUM(CASE WHEN SeverityLevel BETWEEN @c1min AND @c1max THEN SeverityCount ELSE 0 END),
       SUM(CASE WHEN SeverityLevel BETWEEN @c2min AND @c2max THEN SeverityCount ELSE 0 END),
       SUM(CASE WHEN SeverityLevel BETWEEN @c3min AND @c3max THEN SeverityCount ELSE 0 END),
       SUM(CASE WHEN SeverityLevel BETWEEN @c4min AND @c4max THEN SeverityCount ELSE 0 END)
       FROM dbo.ViewServerObject V, dbo.PortalSeverityEventSummary S 
  WHERE V.ViewID = @viewid AND V.SrvObjID = S.RootSrvObjID )
  as T(openv, warning, info, diag)
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


