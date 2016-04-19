IF OBJECT_ID ( 'dbo.MetaD_SetJobCommentMProperty', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[MetaD_SetJobCommentMProperty]
GO

CREATE PROCEDURE dbo.MetaD_SetJobCommentMProperty @jobid int,@parentjob int,@lastcomment nvarchar(3000) = NULL,@commenthistory ntext = NULL
WITH ENCRYPTION
AS
BEGIN
	DECLARE @pidx int,@stime int,@nRet int
	DECLARE @pret int,@childjob int
	DECLARE @childjobs TABLE(jobid int)
	SET NOCOUNT ON
	SELECT @nRet = -1
	EXEC master..nqp_sp_try 'MetaD_SetJobCommentMProperty', @pidx output, @stime output
	IF (@parentjob = 1)
	BEGIN
		INSERT @childjobs (jobid) SELECT JobID as jobid from dbo.Job where ParentJobID = @jobid
		IF (@@ERROR <> 0)
		BEGIN
			EXEC master..nqp_sp_error @pidx
			RAISERROR('MetaD_SetJobCommentMProperty : Failed to get child jobs for job %d', 18, -1,@jobid)
			RETURN @nRet
		END
	END
	BEGIN TRANSACTION
	IF (@parentjob <> 1) 
	BEGIN
		EXEC @pret=dbo.MetaD_SetMPropertyValue N'19FB830F-8FF6-488A-B2F4-1E0DD0AF932D',N'Job',@jobid,@lastcomment
		IF (@@ERROR <> 0 OR @pret <> 0)
		BEGIN
			ROLLBACK TRANSACTION
			EXEC master..nqp_sp_error @pidx
			RAISERROR('MetaD_SetJobCommentMProperty : Failed to set property value for entity id %d', 18, -1,@jobid)
			RETURN @nRet
		END
		
		EXEC @pret=dbo.MetaD_SetMPropertyValue N'F714C2FC-52D5-47EA-AD90-063FA26FB1DF',N'Job',@jobid,NULL,@commenthistory
		IF (@@ERROR <> 0 OR @pret <> 0)
		BEGIN
			ROLLBACK TRANSACTION
			EXEC master..nqp_sp_error @pidx
			RAISERROR('MetaD_SetJobCommentMProperty : Failed to set property value for entity id %d', 18, -1,@jobid)
			RETURN @nRet
		END
	END
	
	DECLARE c1 CURSOR local forward_only read_only  FOR SELECT jobid from @childjobs
	OPEN c1
	FETCH NEXT FROM c1 INTO @childjob
	IF (@@ERROR <> 0)
	BEGIN
		CLOSE c1
		ROLLBACK TRANSACTION
		EXEC master..nqp_sp_error @pidx
		RAISERROR('MetaD_SetJobCommentMProperty : Failed to get child jobs for %d', 18, -1,@jobid)
		GOTO OUT	
	END
	WHILE (@@FETCH_STATUS = 0)
	BEGIN
		EXEC @pret=dbo.MetaD_SetMPropertyValue N'19FB830F-8FF6-488A-B2F4-1E0DD0AF932D',N'Job',@childjob,@lastcomment
		IF (@@ERROR <> 0 OR @pret <> 0)
		BEGIN
			CLOSE c1
			ROLLBACK TRANSACTION
			EXEC master..nqp_sp_error @pidx
			RAISERROR('MetaD_SetJobCommentMProperty : Failed to set property value for entity id %d', 18, -1,@childjob)
			GOTO OUT
		END
	
		EXEC @pret=dbo.MetaD_SetMPropertyValue N'F714C2FC-52D5-47EA-AD90-063FA26FB1DF',N'Job',@childjob,NULL,@commenthistory
		IF (@@ERROR <> 0 OR @pret <> 0)
		BEGIN
			CLOSE c1
			ROLLBACK TRANSACTION
			EXEC master..nqp_sp_error @pidx
			RAISERROR('MetaD_SetJobCommentMProperty : Failed to set property value for entity id %d', 18, -1,@childjob)
			GOTO OUT
		END		
		FETCH NEXT FROM c1 INTO @childjob
		IF (@@ERROR <> 0)
		BEGIN
			CLOSE c1
			ROLLBACK TRANSACTION
			EXEC master..nqp_sp_error @pidx
			RAISERROR('MetaD_SetJobCommentMProperty : Failed to get child jobs for %d', 18, -1,@jobid)
			GOTO OUT	
		END
	END
	CLOSE c1
	COMMIT TRANSACTION
	SELECT @nRet = 0
	EXEC master..nqp_sp_done @pidx
OUT:
	DEALLOCATE c1
	RETURN @nRet
END


GO


