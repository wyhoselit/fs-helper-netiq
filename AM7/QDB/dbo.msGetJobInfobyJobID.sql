IF OBJECT_ID ( 'dbo.msGetJobInfobyJobID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[msGetJobInfobyJobID]
GO


CREATE PROCEDURE [dbo].[msGetJobInfobyJobID]
	@jobid int 
WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int, @machineobjid int
exec master..nqp_sp_try 'msGetJobInfobyJobID', @pidx output, @stime output

SELECT O.Name,J.MachineObjID,J.KSName
  FROM dbo.Job J (NOLOCK),dbo.Object O (NOLOCK)
 WHERE J.JobID = @jobid
   AND J.MachineObjID = O.ObjID 
   AND J.Status&0x08000000=0
   AND J.ParentJobID IS NOT NULL

IF (@@ERROR <> 0 OR @@ROWCOUNT <> 1)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('msGetJobInfobyJobID: Invalid jobid %d', 18, -1, @jobid)
  RETURN -1
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


