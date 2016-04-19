IF OBJECT_ID ( 'dbo.FetchMachineObjIDFromJobID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchMachineObjIDFromJobID]
GO


CREATE PROCEDURE [dbo].[FetchMachineObjIDFromJobID]
  @jobid int
WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int, @pjobid int
exec master..nqp_sp_try 'FetchMachineObjIDFromJobID', @pidx output, @stime output

SELECT @pjobid = ParentJobID 
 FROM dbo.Job (NOLOCK)
  WHERE JobID = @jobid
   AND Status & 0x08000000 = 0
IF (@@ROWCOUNT <> 1 OR @@ERROR <> 0)
BEGIN
 exec master..nqp_sp_error @pidx
 RAISERROR('FetchMachineObjIDFromJobID: invalid jobid %d', 18,-1,@jobid)
 RETURN -1
END 


IF @pjobid IS NULL  
 SELECT JobID, MachineObjID
  FROM dbo.Job (NOLOCK)
   WHERE ParentJobID = @jobid
    AND Status & 0x08000000 = 0
ELSE
 SELECT JobID, MachineObjID
  FROM dbo.Job (NOLOCK)
   WHERE JobID = @jobid
    AND Status & 0x08000000 = 0

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


