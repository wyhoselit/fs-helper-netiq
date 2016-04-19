IF OBJECT_ID ( 'dbo.GetJobTotalSummaryByViewID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetJobTotalSummaryByViewID]
GO


CREATE PROCEDURE [dbo].[GetJobTotalSummaryByViewID]
	@viewid int ,
	@rootsrvobjid int ,
	@totjob int output ,
	@totrunning int output,
	@totpending int output,
	@totstopped  int output,
	@toterror int output
WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int
exec master..nqp_sp_try 'GetJobTotSummaryByViewID', @pidx output, @stime output

IF (@rootsrvobjid IS NOT NULL)
BEGIN
  SELECT @totjob=sum(J.TotJob),
	@totrunning=sum(J.TotRunning),
	@totpending=sum(J.TotPending),
	@totstopped=sum(J.TotStopped),
	@toterror=sum(J.TotError)
  FROM dbo.ViewServerObject V (NOLOCK),  dbo.PortalJobSummary J (NOLOCK)
  WHERE V.ViewID = @viewid and V.SrvObjID = @rootsrvobjid  and V.SrvObjID = J.RootSrvObjID
END
ELSE
BEGIN
  SELECT @totjob=sum(J.TotJob),
	@totrunning=sum(J.TotRunning),
	@totpending=sum(J.TotPending),
	@totstopped=sum(J.TotStopped),
	@toterror=sum(J.TotError)
  FROM dbo.ViewServerObject V (NOLOCK),  dbo.PortalJobSummary J (NOLOCK)
  WHERE V.ViewID = @viewid and V.SrvObjID = J.RootSrvObjID 
END
IF (@@ROWCOUNT<>1)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('GetJobTotSummaryByViewID: invalid viewid %d', 18, -1, @viewid)
  RETURN -1
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


