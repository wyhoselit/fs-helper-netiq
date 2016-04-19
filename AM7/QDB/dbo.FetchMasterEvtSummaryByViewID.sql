IF OBJECT_ID ( 'dbo.FetchMasterEvtSummaryByViewID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchMasterEvtSummaryByViewID]
GO


CREATE PROCEDURE [dbo].[FetchMasterEvtSummaryByViewID]
	@viewid int ,
	@rootsrvobjid int
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchMasterEvtSummaryByViewID', @pidx output, @stime output
IF (@rootsrvobjid IS NOT NULL)
BEGIN
  SELECT 'TotalOpen'   = ISNULL(opens, 0),
         'TotalAcked'  = ISNULL(acks, 0),
         'TotalClosed' = ISNULL(closes,0)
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
  SELECT 'TotalOpen'   = ISNULL(opens, 0),
         'TotalAcked'  = ISNULL(acks, 0),
         'TotalClosed' = ISNULL(closes,0)
  FROM (
  SELECT sum(M.TotOpenEvent),
         sum(M.TotAckedEvent),
         sum(M.TotClosedEvent)
  FROM dbo.ViewServerObject V (NOLOCK),  dbo.PortalMasterEventSummary M (NOLOCK)
  WHERE V.ViewID = @viewid AND V.SrvObjID = M.RootSrvObjID )
  AS T(opens, acks, closes)
END
IF (@@ROWCOUNT<>1 OR @@ERROR<>0)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('FetchMasterEventSummaryByViewID: invalid viewid %d', 18, -1, @viewid)
  RETURN -1
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


