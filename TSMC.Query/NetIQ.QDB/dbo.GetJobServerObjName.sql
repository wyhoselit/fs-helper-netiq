IF OBJECT_ID ( 'dbo.GetJobServerObjName', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetJobServerObjName]
GO


CREATE PROCEDURE [dbo].[GetJobServerObjName]
  @jobid int,
  @objname varchar(128) output
WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int
exec master..nqp_sp_try 'GetJobServerObjName', @pidx output, @stime output

IF EXISTS (SELECT JobID FROM dbo.Job (NOLOCK) WHERE JobID = @jobid AND Status & 0x08000000 = 0x08000000)
BEGIN
	 exec master..nqp_sp_error @pidx
	 RAISERROR('GetJobServerObjName: invalid jobid %d',18,-1,@jobid)
	 RETURN -1
END

SELECT @objname = O.Name
 FROM dbo.Object O (NOLOCK), dbo.JobObject T (NOLOCK), dbo.Job J (NOLOCK)
 WHERE J.JobID = T.JobID
  AND T.TargetObjID = O.ObjID
  AND J.MachineObjID = O.RootMachineObjID
  AND J.JobID = @jobid
  AND O.Status & 0x08000000 = 0
  AND T.Status & 0x08000000 = 0
IF (@@ERROR <> 0)
BEGIN
	 exec master..nqp_sp_error @pidx
	 RAISERROR('GetJobServerObjName: failed to get server objname for jobid %d',18,-1,@jobid)
	 RETURN -1
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


