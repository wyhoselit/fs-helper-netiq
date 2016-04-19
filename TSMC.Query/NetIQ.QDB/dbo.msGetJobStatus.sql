IF OBJECT_ID ( 'dbo.msGetJobStatus', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[msGetJobStatus]
GO


CREATE PROCEDURE [dbo].[msGetJobStatus]
            @jobid int,
            @status int out,
    @modtime int out
WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int
exec master..nqp_sp_try 'msGetJobStatus', @pidx output, @stime output
 
DECLARE @myerror int
DECLARE @myrowcount int
 
SELECT @status=Status, @modtime = ModificationTime
  FROM dbo.Job (NOLOCK)
  WHERE JobID=@jobid 
SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
IF (@myerror <> 0)
BEGIN
  RAISERROR('msGetJobStatus: SELECT error for jobid %d error=%d',18,-1,
            @jobid, @myerror)
  exec master..nqp_sp_error @pidx
  RETURN -1 
END


IF (@myrowcount = 0)
BEGIN
  SET @status=0x08000000
  SET @modtime = 0   
  RAISERROR('msGetJobStatus: jobid %d does not exist.',18,-1, @jobid)
  exec master..nqp_sp_error @pidx
  RETURN -1     
END
ELSE IF (@myrowcount > 1)
BEGIN
  
  RAISERROR('msGetJobStatus: more than one row of jobid %d exists.',18,-1, @jobid)
  exec master..nqp_sp_error @pidx
  RETURN -1     
END 

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


