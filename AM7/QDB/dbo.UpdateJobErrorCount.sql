IF OBJECT_ID ( 'dbo.UpdateJobErrorCount', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateJobErrorCount]
GO


CREATE PROCEDURE [dbo].[UpdateJobErrorCount] 
	@function int,  
	@jobid int
WITH ENCRYPTION
AS

DECLARE @parentjobid int
DECLARE @w_ksname varchar(255)
SELECT @parentjobid = ParentJobID, @w_ksname = KSName FROM dbo.Job (NOLOCK) WHERE JobID=@jobid AND Status&0x08000000=0
IF (@@ROWCOUNT <> 1)
BEGIN
	RAISERROR('UpdateJobErrorCount: invalid jobid %d',18,-1,@jobid)
	RETURN -1
END


IF (@parentjobid IS NULL) 
BEGIN
	DELETE A
	 FROM dbo.JobErrorCount A, dbo.Job B
	  WHERE A.JobID = B.JobID
	  AND B.ParentJobID = @jobid
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('UpdateJobErrorCount: Error while deleting JobErrorCount for ParentJobID = %d', 18,-1, @jobid)
		RETURN -1
	END
	RETURN 0
END


IF (UPPER(@w_ksname) like 'DISCOVERY_%') RETURN 0

IF (UPPER(@w_ksname) like 'AMADMIN_%') RETURN 0

IF (@function = 0)
BEGIN
	IF EXISTS (SELECT JobID FROM dbo.JobErrorCount(NOLOCK)WHERE JobID = @jobid)
	BEGIN
		DELETE dbo.JobErrorCount WHERE JobID = @jobid
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('UpdateJobErrorCount: Error while deleting JobErrorCount for JobID = %d', 18,-1, @jobid)
			RETURN -1
		END
	END
END
ELSE
BEGIN
	IF EXISTS (SELECT JobID FROM dbo.JobErrorCount(NOLOCK)WHERE JobID = @jobid)
	BEGIN	
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('UpdateJobErrorCount: IF EXISTS (SELECT JobID FROM dbo.JobErrorCount WHERE JobID = @jobid)',
				18,-1)
			RETURN -1
		END
		UPDATE dbo.JobErrorCount
		 SET ErrorCount = ErrorCount + 1,
		     HasBeenPolled = 0
		  WHERE JobID = @jobid
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('UpdateJobErrorCount: Error while updating JobErrorCount for JobID = %d', 18,-1, @jobid)
			RETURN -1
		END
	END
	ELSE
	BEGIN
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('UpdateJobErrorCount: IF EXISTS (SELECT JobID FROM dbo.JobErrorCount WHERE JobID = @jobid)',
				18,-1)
			RETURN -1
		END
		INSERT dbo.JobErrorCount(JobID, ErrorCount)
		 VALUES (@jobid, 1)
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('UpdateJobErrorCount: Error while insertint 1 JobErrorCount for JobID = %d', 18,-1, @jobid)
			RETURN -1
		END

	END
END

RETURN 0


GO


