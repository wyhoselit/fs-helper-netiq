IF OBJECT_ID ( 'dbo.FetchMachStatusByJobID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchMachStatusByJobID]
GO


CREATE Procedure [dbo].[FetchMachStatusByJobID]
	@jobid int,
	@status int output
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchMachStatusByJobID', @pidx output, @stime output
SELECT @status = A.Status 
	FROM dbo.Object A, dbo.Job B
	WHERE A.ObjID = B.MachineObjID
	And   B.JobID = @jobid
IF (@@ERROR <> 0 Or @status IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchMachStatusByJobID: invalid jobid %d', 18, -1, @jobid)
	RETURN -1
END
exec master..nqp_sp_done @pidx, @stime
SET NOCOUNT OFF
RETURN 0


GO


