IF OBJECT_ID ( 'dbo.CreateEventHistory', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateEventHistory]
GO


CREATE PROCEDURE [dbo].[CreateEventHistory]
  @eventid int,
  @operation varchar(40),
  @status int,
  @machinename varchar(128),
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


IF NOT EXISTS (SELECT EventID FROM dbo.Event (NOLOCK) WHERE EventID=@eventid)
BEGIN
  RAISERROR('CreateEventHistory: invalid eventid %d', 18, -1, @eventid)
  RETURN -1
END
IF(@sid IS NULL)
BEGIN
	INSERT INTO dbo.EventHistory (EventID, UserID, LogTime, Operation, Status, ModificationTime, MachineName)
  	VALUES (@eventid, SUSER_SID(), @now, @operation, @status, @mt, @machinename)
END
ELSE
BEGIN
	INSERT INTO dbo.EventHistory (EventID, UserID, LogTime, Operation, Status, ModificationTime, MachineName)
  	VALUES (@eventid, @sid, @now, @operation, @status, @mt, @machinename)
END
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CreateEventHistory: Failed to create Event history entry for eventid %d', 18, -1, @eventid)
  RETURN -1
END 
RETURN 0


GO


