IF OBJECT_ID ( 'dbo.UpdateEventComment', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateEventComment]
GO


CREATE PROCEDURE [dbo].[UpdateEventComment]
	@eventid int,
	@comment varchar(255),
	@accountName nvarchar(255) = ''
WITH ENCRYPTION
AS

DECLARE @mt int, @now int, @old_exist int, @new_exist int, @parenteventid int, @cnt int

BEGIN TRANSACTION UpdateEventComment
SAVE TRANSACTION UpdateEventComment

DECLARE @sid VARBINARY(85)
SET @sid = SUSER_SID(@accountName)

SELECT @parenteventid=ParentEventID,@old_exist=(Status&0x40000000) FROM dbo.Event WHERE EventID=@eventid AND Status&0x80000000=0
IF (@@ROWCOUNT<>1)
BEGIN
  ROLLBACK TRANSACTION UpdateEventComment
  COMMIT TRANSACTION UpdateEventComment
  RAISERROR('UpdateEventComment: invalid eventid %d',18,-1,@eventid)
  RETURN -1
END
EXEC master..nq_now @now output
EXEC master..nq_time @mt output
IF (@comment = '') SELECT @comment = NULL

UPDATE dbo.EventDetail
  SET	Comment=@comment,
  	AckTime=@now,
	AckUserID=@sid
  WHERE EventID=@eventid
IF (@@ERROR<>0)
BEGIN
  ROLLBACK TRANSACTION UpdateEventComment
  COMMIT TRANSACTION UpdateEventComment
  RAISERROR('UpdateEventComment: failed to update EventDetail.Comment %d',18,-1,@eventid)
  RETURN -1
END

SELECT @new_exist = CASE WHEN @comment IS NULL THEN 0 ELSE 0x40000000 END
UPDATE dbo.Event
  SET Status = (Status&0xBFFFFFFF)|@new_exist,ModificationTime=@mt
  WHERE EventID=@eventid
IF (@@ERROR<>0) 
BEGIN
  ROLLBACK TRANSACTION UpdateEventComment
  COMMIT TRANSACTION UpdateEventComment
  RAISERROR('UpdateEventComment: failed to update Event.Status %d',18,-1,@eventid)
  RETURN -1
END


IF (@new_exist<>@old_exist AND @parenteventid IS NOT NULL)
BEGIN
  SELECT @cnt = CASE WHEN @new_exist>@old_exist THEN 1 ELSE -1 END
  UPDATE dbo.Event
    SET ChildComment = CASE WHEN ChildComment+@cnt>=0 THEN ChildComment+@cnt ELSE 0 END,
	ModificationTime=@mt
    WHERE EventID=@parenteventid
  IF (@@ERROR<>0) 
  BEGIN
    ROLLBACK TRANSACTION UpdateEventComment
    COMMIT TRANSACTION UpdateEventComment 
    RAISERROR('UpdateEventComment: failed to update Event.ChildComment of event %d',18,-1,@parenteventid)
    RETURN -1
  END
END
COMMIT TRANSACTION UpdateEventComment
RETURN 0


GO


