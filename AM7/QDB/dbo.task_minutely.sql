IF OBJECT_ID ( 'dbo.task_minutely', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[task_minutely]
GO


CREATE PROCEDURE [dbo].[task_minutely]
WITH ENCRYPTION
AS
DECLARE @rc int
DECLARE @mt int
DECLARE @RowCount int 
EXEC master..nq_time @mt output



EXEC @rc = dbo.RestartErroredJobs
IF (@rc <> 0) 
BEGIN
	RAISERROR('task_minutely: Failed to execute RestartErroredJobs',18,-1)
END
IF EXISTS(SELECT 1 FROM dbo.GlobalPref WHERE id = 175 and val = 1)
BEGIN
	EXEC @rc = dbo.Restart_PolicyJobs 1
	IF (@rc <> 0) 
	BEGIN
		RAISERROR('task_minutely: Failed to execute Restart_PolicyJobs. Stopped monitoring policy jobs will not be restarted',18,-1)
	END
END

IF EXISTS (SELECT * FROM dbo.DataRejected)
BEGIN	
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('task_minutely: failed in IF EXISTS (SELECT * FROM dbo.DataRejected)', 18, -1) 
		RETURN -1
	END
	
	UPDATE dbo.DataRejected
	 SET DataID = B.DataID
	  FROM dbo.DataRejected A, dbo.DataHeader B
	   WHERE A.JobID = B.JobID
		AND A.StreamID = B.StreamID
		AND A.StreamID IS NOT NULL
		AND B.Status & 0x08000000 = 0

	UPDATE dbo.DataRejected
	 SET DataID = B.DataID
	  FROM dbo.DataRejected A, dbo.DataHeader B
	   WHERE A.JobID = B.JobID
		AND A.StreamName = B.StreamName
		AND A.StreamName IS NOT NULL
		AND B.Status & 0x08000000 = 0
	IF EXISTS (SELECT * FROM dbo.DataRejected WHERE DataID IS NOT NULL)
	BEGIN
		IF (@@ERROR<>0)
		BEGIN
			RAISERROR('task_minutely: failed in IF EXISTS (SELECT * FROM dbo.DataRejected WHERE DataID IS NOT NULL)', 18, -1) 
			RETURN -1
		END

		DECLARE @dataid int, @jobid int, @streamid int, @value float, @time int, @biasedtime int, @detailLen int, 
			@streamname varchar(1024), @detailtext varchar(8000) 
		DECLARE datarejected_cursor CURSOR FOR
			SELECT JobID, StreamID, Value, Time, BiasedTime, StreamName, Detail, datalength(Detail) FROM dbo.DataRejected WHERE DataID IS NOT NULL
		OPEN datarejected_cursor
		FETCH NEXT FROM datarejected_cursor INTO @jobid, @streamid, @value, @time, @biasedtime, @streamname, @detailtext, @detailLen 
		WHILE (@@FETCH_STATUS = 0)
		BEGIN
			EXEC @rc = dbo.CreateData @dataid OUTPUT, @jobid, @streamid, @value, @time, @biasedtime, @streamname, @detailtext
			IF (@rc <> 0) 
			BEGIN
				RAISERROR('task_minutely: Failed to execute CreateData',18,-1)
			END
			ELSE	
			Begin
				IF (@detailLen >8000)
				Begin
				  Update dbo.Data  Set Detaillong = Detail From dbo.DataRejected R
					Where R.DataID =@dataid AND dbo.Data.DataID = @dataid 
					AND dbo.Data.Value = @value AND dbo.Data.Time = @time AND dbo.Data.BiasedTime =@biasedtime
				  IF (@@ERROR<>0)
					RAISERROR('task_minutely: Failed to update DetailLong value in Data Table. Detaillong truncated to 8000 charecters.', 18, -1) 
				  Update dbo.ArchiveData  Set Detaillong = Detail From dbo.DataRejected R
					Where R.DataID =@dataid AND dbo.ArchiveData.DataID = @dataid 
					AND dbo.ArchiveData.Value = @value AND dbo.ArchiveData.Time = @time 
					AND dbo.ArchiveData.BiasedTime =@biasedtime
				IF (@@ERROR<>0)
					RAISERROR('task_minutely: Failed to update DetailLong value in ArchiveData Table. Detaillong truncated to 8000 charecters.', 18, -1) 
				End
			End 
			FETCH NEXT FROM datarejected_cursor INTO @jobid, @streamid, @value, @time, @biasedtime, @streamname, @detailtext, @detailLen
		END
		DEALLOCATE datarejected_cursor
		DELETE dbo.DataRejected
		 WHERE  DataID IS NOT NULL
	END
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('task_minutely: failed in IF EXISTS (SELECT * FROM dbo.DataRejected WHERE DataID IS NOT NULL)', 18, -1) 
		RETURN -1
	END

	
	SELECT @RowCount = Count(*) FROM dbo.DataRejected WHERE DataID IS NULL 
	IF (@RowCount > 1000) 
		Delete dbo.DataRejected WHERE DataID IS NULL AND ModificationTime > Time + 86400 

	UPDATE dbo.DataRejected
	 SET ModificationTime = @mt
END
IF (@@ERROR<>0)
BEGIN
	RAISERROR('task_minutely: failed in IF EXISTS (SELECT * FROM dbo.DataRejected)', 18, -1) 
	RETURN -1
END
Exec @rc = dbo.set_parentjobcount 1
IF (@@error <> 0 Or @rc <> 0 Or @rc IS NULL)
BEGIN
	RAISERROR('task_minutely: set_parentjobcount failed.', 18, -1)
	RETURN -1
END




DECLARE	@del_pending_job_id int

DECLARE	del_pending_job_cursor CURSOR FOR
SELECT	DISTINCT JobID
FROM	dbo.Job (NOLOCK)
WHERE	((Status & 0x00000108) = 0x00000108) and (@mt > (ModificationTime + 300)) 

OPEN	del_pending_job_cursor 

	FETCH NEXT FROM del_pending_job_cursor INTO @del_pending_job_id
	WHILE (@@FETCH_STATUS = 0)
	BEGIN

		EXEC dbo.DeleteJob @del_pending_job_id
	
		

		FETCH NEXT FROM del_pending_job_cursor INTO @del_pending_job_id
	END

CLOSE		del_pending_job_cursor 
DEALLOCATE	del_pending_job_cursor 



RETURN 0


GO


