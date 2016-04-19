IF OBJECT_ID ( 'dbo.FetchSevEvtSummaryByViewID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchSevEvtSummaryByViewID]
GO


CREATE PROCEDURE [dbo].[FetchSevEvtSummaryByViewID]
	@viewid int ,
	@rootsrvobjid int
WITH ENCRYPTION
AS
DECLARE @rc int
DECLARE @c1min int, @c1max int, @c2min int, @c2max int, @c3min int, @c3max int, @c4min int, @c4max int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchSevEvtSummaryByViewID', @pidx output, @stime output
EXEC @rc = dbo.GetGlobalSeverity @c1min out,@c1max out, @c2min out, @c2max out, @c3min out,@c3max out, @c4min out, @c4max out
IF (@rc <> 0)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('FetchSevEvtSummaryByViewID: failed to get all severity level preferences, viewid: %s',18,-1, @viewid)
  RETURN -1
END

IF (@rootsrvobjid IS NOT NULL)
BEGIN
  SELECT 'TotSevere' =  ISNULL(severe, 0),
         'TotWarning' = ISNULL(warning, 0),
		 'TotInformation' = ISNULL(info, 0),
		 'TotDiagnostic' = ISNULL(diag, 0)
  FROM (SELECT
       SUM(CASE WHEN SeverityLevel BETWEEN @c1min AND @c1max THEN SeverityCount ELSE 0 END),
       SUM(CASE WHEN SeverityLevel BETWEEN @c2min AND @c2max THEN SeverityCount ELSE 0 END),
       SUM(CASE WHEN SeverityLevel BETWEEN @c3min AND @c3max THEN SeverityCount ELSE 0 END),
       SUM(CASE WHEN SeverityLevel BETWEEN @c4min AND @c4max THEN SeverityCount ELSE 0 END)
       FROM dbo.ViewServerObject V (NOLOCK), dbo.PortalSeverityEventSummary S (NOLOCK)
  WHERE V.ViewID = @viewid and V.SrvObjID = @rootsrvobjid AND V.SrvObjID = S.RootSrvObjID )
  as T(severe, warning, info, diag)
END
ELSE
BEGIN
  SELECT 'TotSevere' =  ISNULL(severe, 0),
         'TotWarning' = ISNULL(warning, 0),
		 'TotInformation' = ISNULL(info, 0),
		 'TotDiagnostic' = ISNULL(diag, 0)
  FROM (SELECT 
       SUM(CASE WHEN SeverityLevel BETWEEN @c1min AND @c1max THEN SeverityCount ELSE 0 END),
       SUM(CASE WHEN SeverityLevel BETWEEN @c2min AND @c2max THEN SeverityCount ELSE 0 END),
       SUM(CASE WHEN SeverityLevel BETWEEN @c3min AND @c3max THEN SeverityCount ELSE 0 END),
       SUM(CASE WHEN SeverityLevel BETWEEN @c4min AND @c4max THEN SeverityCount ELSE 0 END)
       FROM dbo.ViewServerObject V (NOLOCK),  dbo.PortalSeverityEventSummary S (NOLOCK)
  WHERE V.ViewID = @viewid AND V.SrvObjID = S.RootSrvObjID )
  as T(severe, warning, info, diag)
END
IF (@@ROWCOUNT<>1 OR @@ERROR<>0)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('FetchSevEvtSummaryByViewID: invalid viewid [%d]',18,-1,@viewid)
  RETURN -1
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


