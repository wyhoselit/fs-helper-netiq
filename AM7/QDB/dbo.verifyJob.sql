IF OBJECT_ID ( 'dbo.verifyJob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[verifyJob]
GO


CREATE PROCEDURE [dbo].[verifyJob]
	@jobid int,
	@caller varchar(255)
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @mt int

DECLARE @parenteventid int
DECLARE @machineobjid int
DECLARE @now int
DECLARE @occurrence int
DECLARE @msg varchar(255)
DECLARE @agtmsg varchar(2000)
DECLARE @rc int 

exec master..nq_time @mt out
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'verifyJob', @pidx output, @stime output

if NOT EXISTS (SELECT 1 from dbo.Job where JobID = @jobid AND Status&0x08000000 = 0 )
BEGIN
	
	exec master..nqp_sp_error @pidx
	return 0 
END

DECLARE @parentjob int
DECLARE @childcount int
DECLARE @childJobCount int
DECLARE @vchildJobCount int
SELECT @parentjob = ParentJobID FROM dbo.Job where JobID = @jobid
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('verifyJob/%s: error in finding parent event for jobid %d',18,-1,@caller, @jobid)
	exec master..nqp_sp_error @pidx
	return -1 
END

IF @parentjob IS NOT NULL  
BEGIN 
	
	IF NOT EXISTS (SELECT 1 FROM dbo.Job WHERE JobID = @parentjob)
	BEGIN
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('verifyJob/%s: error in "IF NOT EXISTS (SELECT 1 FROM dbo.Job WHERE JobID = @parentjob)" for jobid %d',18,-1,@caller, @jobid)
			exec master..nqp_sp_error @pidx
			return -1
		END
		RAISERROR('verifyJob/%s: missing parent for jobid %d',18,-1,@caller, @jobid)
		
		exec master..nqp_sp_error @pidx
		return -2
	END
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('verifyJob/%s: error in "IF NOT EXISTS (SELECT 1 FROM dbo.Job WHERE JobID = @parentjob)" for jobid %d',18,-1,@caller, @jobid)
		exec master..nqp_sp_error @pidx
		return -1
	END

	
	SELECT @vchildJobCount = ChildCount FROM dbo.Job WHERE JobID = @parentjob
	SELECT @childJobCount = COUNT(*)
		FROM dbo.Job
		WHERE ParentJobID = @parentjob
		
		AND Status&0x08000000 = 0  
END
ELSE 
BEGIN
	SELECT @parentjob = @jobid
	
	SELECT @childcount = COUNT(*) FROM dbo.Job WHERE ParentJobID = @jobid
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('verifyJob/%s: error in "SELECT @childcount = COUNT(*) FROM dbo.Job WHERE ParentJobID = @jobid" for jobid %d',18,-1,@caller, @jobid)
		exec master..nqp_sp_error @pidx
		return -1
	END
	SELECT @vchildJobCount = ChildCount FROM dbo.Job WHERE JobID = @jobid   
	IF (@vchildJobCount > 0) And (@childcount = 0)
	BEGIN
		
		RAISERROR('verifyJob/%s: missing children for job %d',18,-1,@caller, @jobid)
		exec master..nqp_sp_error @pidx
		RETURN -3
	END
	
	SELECT @childJobCount = COUNT(*)
		FROM dbo.Job
		WHERE ParentJobID = @jobid
		
		AND Status&0x08000000 = 0  
END

IF (@vchildJobCount <> @childJobCount) 
BEGIN
	
	
	UPDATE dbo.GlobalPref
		SET val = 0
		WHERE id = 9999 
	
	
	RAISERROR('verifyJob/%s: @parentJobCount (%d) <> @childJobCount (%d) for jobid %d;',
		  18,-1,@caller, @vchildJobCount, @childJobCount, @jobid)
	SELECT @msg    = 'verifyJob: inconsistency occurs where parentJobCount <> childJobCount'
	SELECT @agtmsg = 'verifyJob/' + convert(varchar(255),@caller) + ': @parentJobCount (' + convert(varchar(255),@vchildJobCount) + ') <> @childJobCount ('
				+ convert(varchar(255),@childJobCount) + ') for jobid ' + convert(varchar(255),@jobid)
	EXEC master..nq_now @now output
        SELECT @machineobjid = MachineObjID FROM dbo.Job where JobID = @jobid
	EXEC dbo.CreateEvent @rc output, @parenteventid output, @jobid, @machineobjid,
		@now, NULL, NULL, NULL, NULL, 5, @msg, NULL, @occurrence output, @agtmsg, 
		1, NULL            
	exec master..nqp_sp_error @pidx
	return -5
END 

DECLARE @targetObj int
DECLARE TargetObj_cursor CURSOR For
SELECT TargetObjID FROM dbo.JobObject WHERE JobID = @jobid
open TargetObj_cursor
FETCH NEXT FROM TargetObj_cursor INTO @targetObj
WHILE (@@FETCH_STATUS = 0)
BEGIN
    IF (@targetObj IS NULL OR @targetObj <= 0 OR @@ERROR <> 0)
    BEGIN
	
        CLOSE TargetObj_cursor
        DEALLOCATE TargetObj_cursor
	RAISERROR('verifyJob/%s: error in "SELECT @targetObj = ObjID FROM dbo.Job WHERE JobID = @jobid" for jobid %d',18,-1,@caller, @jobid)
	exec master..nqp_sp_error @pidx
	RETURN -4
    END

    
    DECLARE @jobcount int
    DECLARE @ojobcount int
    SELECT  @jobcount = COUNT(*)
	FROM dbo.Job J, dbo.JobObject O
	WHERE J.Status&0x08000000 = 0  
	AND J.Status&0xFF = 1  
	AND J.ParentJobID IS NOT NULL
	AND TargetObjID = @targetObj

        And J.JobID = O.JobID
    IF (@@ERROR<>0)
    BEGIN
        CLOSE TargetObj_cursor
        DEALLOCATE TargetObj_cursor
	RAISERROR('verifyJob/%s: error in "SELECT  @jobcount = COUNT(*) FROM dbo.Job ..." for jobid %d',18,-1,@caller, @jobid)
	exec master..nqp_sp_error @pidx
	RETURN -1
    END

    SELECT  @ojobcount = JobCount
	FROM dbo.Object
	WHERE ObjID = @targetObj
    IF (@@ERROR<>0)
    BEGIN
        CLOSE TargetObj_cursor
        DEALLOCATE TargetObj_cursor
	RAISERROR('verifyJob/%s: error in "SELECT  @ojobcount = JobCount..." for jobid %d objid %d',18,-1,@caller, @jobid, @targetObj)
	exec master..nqp_sp_error @pidx
	RETURN -1
    END
    IF (@ojobcount <> @jobcount) 
    BEGIN
	
	
	UPDATE dbo.GlobalPref
		SET val = 0
		WHERE id = 9999 

	

	
        CLOSE TargetObj_cursor
        DEALLOCATE TargetObj_cursor
	RAISERROR('verifyJob/%s: @ojobcount (%d) <> @jobcount (%d) for jobid %d objid %d.', 18, -1, @caller, @ojobcount, @jobcount, @jobid, @targetObj)
	SELECT @msg    = 'verifyJob: inconsistency occurs where objectjobcount <> actualjobcount'
	SELECT @agtmsg = 'verifyJob/' + convert(varchar(255),@caller) + ': @ojobcount (' + convert(varchar(255),@ojobcount) + ') <> @jobcount ('
				+ convert(varchar(255),@jobcount) + ') for jobid ' + convert(varchar(255),@jobid) + ' for objid ' + convert(varchar(255),@targetObj)
	EXEC master..nq_now @now output
        SELECT @machineobjid = MachineObjID from dbo.Job where JobID = @jobid
	EXEC dbo.CreateEvent @rc output, @parenteventid output, @jobid, @machineobjid,
		@now, NULL, NULL, NULL, NULL, 5, @msg, NULL, @occurrence output, @agtmsg, 
		1, NULL            
	exec master..nqp_sp_error @pidx
	return -5
   END 
   FETCH NEXT FROM TargetObj_cursor INTO @targetObj
END
CLOSE TargetObj_cursor
DEALLOCATE TargetObj_cursor
exec master..nqp_sp_done @pidx, @stime
RETURN 0



GO


