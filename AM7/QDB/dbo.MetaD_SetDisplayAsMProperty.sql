IF OBJECT_ID ( 'dbo.MetaD_SetDisplayAsMProperty', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[MetaD_SetDisplayAsMProperty]
GO

CREATE PROCEDURE dbo.MetaD_SetDisplayAsMProperty @jobid int,@parentjob int,
		@shortdisplayas nvarchar(256) = NULL,@longdisplayas nvarchar(3000) = NULL
WITH ENCRYPTION
AS
BEGIN
	DECLARE @pidx int,@stime int
	DECLARE @pret int
	DEClARE @nRet int,@childjob int
	DECLARE @childjobs TABLE(jobid int)
	SET NOCOUNT ON
	
	SET @nRet = -1
	EXEC master..nqp_sp_try 'MetaD_SetDisplayAsMProperty', @pidx output, @stime output
	IF (@jobid IS NULL)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('MetaD_SetDisplayAsMProperty : job id is null', 18, -1)
		RETURN @nRet
	END
	
	IF (@parentjob = 1)
	BEGIN
		INSERT @childjobs(jobid) SELECT JobID as jobid from dbo.Job 
			WHERE ParentJobID = @jobid
		IF (@@ERROR <> 0)
		BEGIN
			EXEC master..nqp_sp_error @pidx
			RAISERROR('MetaD_SetDisplayAsMProperty : Failed to get child jobs for job %d', 18, -1,@jobid)
			GOTO OUT
		END
	END
	
	BEGIN TRANSACTION
	IF (@parentjob <> 1) 
	BEGIN
		IF (EXISTS(SELECT 1 FROM dbo.Job WITH (updlock,rowlock) WHERE JobID = @jobid))
		BEGIN
			UPDATE dbo.Job SET DisplayAs = @shortdisplayas WHERE JobID = @jobid
			IF (@@ERROR <> 0)
			BEGIN
				ROLLBACK TRANSACTION
				EXEC master..nqp_sp_error @pidx
				RAISERROR('MetaD_SetDisplayAsMProperty : failed to update job display as id %d', 18, -1,@jobid)
				GOTO OUT
			END
		END
		ELSE
		BEGIN
			ROLLBACK TRANSACTION
			EXEC master..nqp_sp_error @pidx
			RAISERROR('MetaD_SetDisplayAsMProperty : Job not found, id %d', 18, -1,@jobid)
			GOTO OUT
		END
		EXEC @pret=dbo.MetaD_SetMPropertyValue N'F5625F7E-117F-41A9-BE0B-835D8BCA3225',N'Job',@jobid,@longdisplayas
		IF (@@ERROR <> 0 OR @pret <> 0)
		BEGIN
			ROLLBACK TRANSACTION
			EXEC master..nqp_sp_error @pidx
			RAISERROR('MetaD_SetDisplayAsMProperty : Failed to set property value for entity id %d', 18, -1,@jobid)
			GOTO OUT
		END
	END
	
	DECLARE c1 CURSOR read_only forward_only local FOR SELECT jobid FROM @childjobs
	
	IF (EXISTS(SELECT 1 FROM @childjobs))
	BEGIN
		UPDATE dbo.Job SET DisplayAs = @shortdisplayas 
		FROM dbo.Job as A INNER JOIN @childjobs as B
		ON A.JobID = B.jobid
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION
			EXEC master..nqp_sp_error @pidx
			RAISERROR('MetaD_SetDisplayAsMProperty : failed to update job display for child jobs, %d', 18, -1,@jobid)
			GOTO OUT1
		END
		
		OPEN c1
		FETCH NEXT from c1 INTO @childjob
		IF (@@ERROR <> 0)
		BEGIN
			CLOSE c1
			ROLLBACK TRANSACTION
			EXEC master..nqp_sp_error @pidx
			RAISERROR('MetaD_SetDisplayAsMProperty : Failed to get child job %d', 18, -1,@jobid)
			GOTO OUT1
		END
		WHILE (@@FETCH_STATUS = 0)
		BEGIN
			EXEC @pret=dbo.MetaD_SetMPropertyValue N'F5625F7E-117F-41A9-BE0B-835D8BCA3225',N'Job',@childjob,@longdisplayas
			IF (@@ERROR <> 0 OR @pret <> 0)
			BEGIN
				CLOSE c1
				ROLLBACK TRANSACTION
				EXEC master..nqp_sp_error @pidx
				RAISERROR('MetaD_SetDisplayAsMProperty : Failed to set property value for entity id %d', 18, -1,@childjob)
				GOTO OUT1
			END	
			FETCH NEXT FROM c1 INTO @childjob
			IF (@@ERROR <> 0)
			BEGIN
				CLOSE c1
				ROLLBACK TRANSACTION
				EXEC master..nqp_sp_error @pidx
				RAISERROR('MetaD_SetDisplayAsMProperty : Failed to get child job %d', 18, -1,@jobid)
				GOTO OUT1
			END
		END
		CLOSE c1
	END
	SELECT @nRet = 0
	COMMIT TRANSACTION
	EXEC master..nqp_sp_done @pidx
OUT1:
	DEALLOCATE c1
OUT:
	RETURN @nRet
END


GO


