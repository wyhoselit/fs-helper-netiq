IF OBJECT_ID ( 'dbo.verifyObjectJob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[verifyObjectJob]
GO


CREATE PROCEDURE [dbo].[verifyObjectJob]
	@objid int,
	@caller varchar(255)
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @mt int

DECLARE @parenteventid int
DECLARE @jobid int
DECLARE @machineobjid int
DECLARE @now int
DECLARE @occurrence int
DECLARE @msg varchar(255)
DECLARE @agtmsg varchar(2000)
DECLARE @rc int 

exec master..nq_time @mt out
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'verifyObjectJob', @pidx output, @stime output

if NOT EXISTS (SELECT 1 from dbo.Object where ObjID = @objid AND Status&0x08000000 = 0 )
BEGIN
	
	exec master..nqp_sp_error @pidx
	return 0 
END

DECLARE @jobcount int
DECLARE @ojobcount int
SELECT  @jobcount = COUNT(*)
	FROM dbo.Job J, dbo.JobObject O
	WHERE J.Status&0x08000000 = 0  
	AND J.Status&0xFF = 1  
	AND J.ParentJobID IS NOT NULL
	AND O.TargetObjID = @objid
        AND J.JobID = O.JobID

IF (@@ERROR<>0)
BEGIN
	RAISERROR('verifyObjectJob/%s: error in "SELECT  @jobcount = COUNT(*) FROM dbo.Job ..." for objid %d',18,-1,@caller, @objid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

SELECT  @ojobcount = JobCount
	FROM dbo.Object
	WHERE ObjID = @objid
IF (@@ERROR<>0)
BEGIN
	RAISERROR('verifyObjectJob/%s: error in "SELECT  @ojobcount = JobCount..." for objid %d',18,-1,@caller, @objid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

IF (@ojobcount <> @jobcount) 
BEGIN
	
	
	UPDATE dbo.GlobalPref
		SET val = 0
		WHERE id = 9999 

	

	
	RAISERROR('verifyObjectJob/%s: @ojobcount (%d) <> @jobcount (%d) for objid %d.',
		18,-1,@caller, @ojobcount, @jobcount, @objid)
	SELECT @msg    = 'verifyObjectJob: inconsistency occurs where objectjobcount <> actualjobcount'
	SELECT @agtmsg = 'verifyObjectJob/' + convert(varchar(255),@caller) + ': @ojobcount (' + convert(varchar(255),@ojobcount) + ') <> @jobcount ('
				+ convert(varchar(255),@jobcount) + ' for objid ' + convert(varchar(255),@objid)
	EXEC master..nq_now @now output
        SET ROWCOUNT 1
        SELECT @jobid = JobID FROM dbo.JobObject where TargetObjID = @objid
        SELECT @machineobjid = MachineObjID FROM dbo.Job where JobID = @jobid
	SET ROWCOUNT 0
	EXEC dbo.CreateEvent @rc output, @parenteventid output, @jobid, @machineobjid,
		@now, NULL, NULL, NULL, NULL, 5, @msg, NULL, @occurrence output, @agtmsg, 
		1, NULL            
	exec master..nqp_sp_error @pidx
	return -5
END 
exec master..nqp_sp_done @pidx, @stime
RETURN 0



GO


