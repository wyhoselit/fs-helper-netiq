IF OBJECT_ID ( 'dbo.CreateJobHistory', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateJobHistory]
GO


CREATE PROCEDURE [dbo].[CreateJobHistory]
  @jobid int,
  @ksname varchar(256),
  @status int,
  @operation varchar(40),
  @versid int,
  @buildid varchar(20),
  @sourceid int,
  @accountName nvarchar(256) = ''
WITH ENCRYPTION
AS
DECLARE @now int, @mt int
EXEC master..nq_time @mt out
EXEC master..nq_now @now output

DECLARE @sid VARBINARY(85)
IF(@accountName <> '' AND @accountName IS NOT NULL)
BEGIN
SET @sid = SUSER_SID(@accountName)
END

IF NOT EXISTS (SELECT JobID FROM dbo.Job WHERE JobID=@jobid)
BEGIN
  RAISERROR('CreateJobHistory: invalid jobid %d', 18, -1, @jobid)
  RETURN -1
END
IF(@sid IS NULL)
BEGIN
	INSERT INTO dbo.JobHistory (JobID, KSName, Status, LogTime, Operation, UserID, VersID, BuildID, SourceID, ModificationTime)
  	VALUES (@jobid, @ksname, @status, @now, @operation, SUSER_SID(), @versid, @buildid, @sourceid, @mt)
END
ELSE
BEGIN
	INSERT INTO dbo.JobHistory (JobID, KSName, Status, LogTime, Operation, UserID, VersID, BuildID, SourceID, ModificationTime)
  	VALUES (@jobid, @ksname, @status, @now, @operation, @sid, @versid, @buildid, @sourceid, @mt)
END
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CreateJobHistory: Failed to create history entry for jobid %d', 18, -1, @jobid)
  RETURN -1
END 
RETURN 0


GO


