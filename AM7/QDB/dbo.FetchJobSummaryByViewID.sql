IF OBJECT_ID ( 'dbo.FetchJobSummaryByViewID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchJobSummaryByViewID]
GO


CREATE PROCEDURE [dbo].[FetchJobSummaryByViewID]
	@viewid int ,
	@rootsrvobjid int 
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchJobSummaryByViewID', @pidx output, @stime output
IF (@rootsrvobjid IS NOT NULL)
BEGIN
  SELECT 'TotalJob'     = ISNULL(totaljob, 0),
         'TotalRunning' = ISNULL(totalrunning, 0),
         'TotalPending' = ISNULL(totalpending,0),
         'TotalStopped' = ISNULL(totalstopped,0),
         'TotalError'   = ISNULL(totalerror,0)
  FROM (
  SELECT sum(J.TotJob),
         sum(J.TotRunning),
         sum(J.TotPending),
         sum(J.TotStopped),
         sum(J.TotError)
  FROM dbo.ViewServerObject V (NOLOCK),  dbo.PortalJobSummary J (NOLOCK)
  WHERE V.ViewID = @viewid and V.SrvObjID = @rootsrvobjid  and V.SrvObjID = J.RootSrvObjID)
  AS T (totaljob, totalrunning, totalpending, totalstopped, totalerror)
END
ELSE
BEGIN
  SELECT 'TotalJob'     = ISNULL(totaljob, 0),
         'TotalRunning' = ISNULL(totalrunning, 0),
         'TotalPending' = ISNULL(totalpending,0),
         'TotalStopped' = ISNULL(totalstopped,0),
         'TotalError'   = ISNULL(totalerror,0)
  FROM (
  SELECT sum(J.TotJob),
         sum(J.TotRunning),
         sum(J.TotPending),
         sum(J.TotStopped),
         sum(J.TotError)
  FROM dbo.ViewServerObject V (NOLOCK),  dbo.PortalJobSummary J (NOLOCK)
  WHERE V.ViewID = @viewid and V.SrvObjID = J.RootSrvObjID)
  AS T (totaljob, totalrunning, totalpending, totalstopped, totalerror)
END
IF (@@ROWCOUNT<>1 OR @@ERROR<>0)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('FetchJobSummaryByViewID: invalid viewid %d', 18, -1, @viewid)
  RETURN -1
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


