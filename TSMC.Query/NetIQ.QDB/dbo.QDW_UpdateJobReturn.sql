IF OBJECT_ID ( 'dbo.QDW_UpdateJobReturn', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[QDW_UpdateJobReturn]
GO


CREATE PROCEDURE [dbo].[QDW_UpdateJobReturn]
WITH ENCRYPTION
AS

DECLARE @mt INT
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'QDW_UpdateJobReturn', @pidx output, @stime output
EXEC dbo.QDW_FetchEndModTime 'Job', @mt OUTPUT

UPDATE dbo.Job
 SET QDW_Flag = 0 
  FROM dbo.Job A, dbo.QDW_JobID B
   WHERE A.JobID = B.JobID
   AND A.ModificationTime <= @mt  
   AND A.QDW_Flag IS NULL
IF (@@ERROR <> 0)
BEGIN
  RAISERROR('QDW_UpdateJobReturn: Update dbo.Job ... failed',18,-1)
  exec master..nqp_sp_error @pidx
  RETURN -1 
END

DELETE dbo.QDW_Text
IF (@@ERROR <> 0)
BEGIN
  RAISERROR('QDW_UpdateJobReturn: DELETE dbo.QDW_Text... failed',18,-1)
  exec master..nqp_sp_error @pidx
  RETURN -1 
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


