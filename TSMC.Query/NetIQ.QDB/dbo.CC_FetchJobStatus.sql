IF OBJECT_ID ( 'dbo.CC_FetchJobStatus', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_FetchJobStatus]
GO


CREATE PROCEDURE [dbo].[CC_FetchJobStatus] @JobID int = null
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_FetchJobStatus', @pidx output, @stime output


IF (@JobID is null)
BEGIN
exec master..nqp_sp_error @pidx
RAISERROR('CC_FetchJobStatus: JobID cannot be  NULL.',18,-1)
RETURN -1
END

SELECT Status,ModificationTime FROM dbo.Job WHERE JobID =  @JobID

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


