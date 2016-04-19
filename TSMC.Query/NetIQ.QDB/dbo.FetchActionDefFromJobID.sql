IF OBJECT_ID ( 'dbo.FetchActionDefFromJobID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchActionDefFromJobID]
GO


CREATE PROCEDURE [dbo].[FetchActionDefFromJobID]
	@jobid int, 
	@actionpt int out, 
	@action_len int out
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchActionDefFromJobID', @pidx output, @stime output

SELECT @actionpt = B.ActionDefXMLPt FROM dbo.Job A, dbo.Props B WHERE A.JobID =@jobid AND B.PropID = A.PropID AND A.Status&0x08000000=0
IF (@@ROWCOUNT <>1 OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchActionDefFromJobID: 0 or multiple entries with JobID = %d',18,-1, @jobid)
	RETURN -1
END

SELECT @action_len = ISNULL(DATALENGTH(TextField),0) FROM dbo.TextPt WHERE TextPointerID = @actionpt
IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchActionDefFromJobID: select from TextPt @action_len failed',18,-1)
	RETURN -1
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


