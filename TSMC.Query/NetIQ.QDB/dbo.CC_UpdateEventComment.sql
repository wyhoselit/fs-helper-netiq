IF OBJECT_ID ( 'dbo.CC_UpdateEventComment', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_UpdateEventComment]
GO


CREATE PROCEDURE [dbo].[CC_UpdateEventComment]
	@eventid int,
	@comment varchar(255)
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_UpdateEventComment: You need to be an admin.',18,-1)
	RETURN -1
END


DECLARE @mt int, @now int, @old_exist int, @new_exist int, @parenteventid int, @cnt int

BEGIN TRANSACTION CC_UpdateEventComment
SAVE TRANSACTION CC_UpdateEventComment

SELECT @parenteventid=ParentEventID,@old_exist=(Status&0x40000000) FROM dbo.Event WHERE EventID=@eventid 
	
IF (@@ROWCOUNT<>1)
BEGIN
  ROLLBACK TRANSACTION CC_UpdateEventComment
  COMMIT TRANSACTION CC_UpdateEventComment
  RAISERROR('CC_UpdateEventComment: invalid eventid %d',18,-1,@eventid)
  RETURN -1
END
EXEC master..nq_now @now output
EXEC master..nq_time @mt output
IF (@comment = '') SELECT @comment = NULL

IF EXISTS (SELECT 1 FROM dbo.EventDetail WHERE EventID = @eventid)
BEGIN
	UPDATE dbo.EventDetail
	  SET	Comment=@comment,
		AckTime=@now,
		AckUserID=SUSER_SID()
	  WHERE EventID=@eventid
	IF (@@ERROR<>0)
	BEGIN
	  ROLLBACK TRANSACTION CC_UpdateEventComment
	  COMMIT TRANSACTION CC_UpdateEventComment
	  RAISERROR('CC_UpdateEventComment: failed to update EventDetail.Comment %d',18,-1,@eventid)
	  RETURN -1
	END
END
ELSE	
BEGIN
	UPDATE dbo.ArchiveEventDetail
	  SET	Comment=@comment,
		AckTime=@now,
		AckUserID=SUSER_SID()
	  WHERE EventID=@eventid
	IF (@@ERROR<>0)
	BEGIN
	  ROLLBACK TRANSACTION CC_UpdateEventComment
	  COMMIT TRANSACTION CC_UpdateEventComment
	  RAISERROR('CC_UpdateEventComment: failed to update ArchiveEventDetail.Comment %d',18,-1,@eventid)
	  RETURN -1
	END
END


SELECT @new_exist = CASE WHEN @comment IS NULL THEN 0 ELSE 0x40000000 END
UPDATE dbo.Event
  SET Status = (Status&0xBFFFFFFF)|@new_exist,ModificationTime=@mt
  WHERE EventID=@eventid
IF (@@ERROR<>0) 
BEGIN
  ROLLBACK TRANSACTION CC_UpdateEventComment
  COMMIT TRANSACTION CC_UpdateEventComment
  RAISERROR('CC_UpdateEventComment: failed to update Event.Status %d',18,-1,@eventid)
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
    ROLLBACK TRANSACTION CC_UpdateEventComment
    COMMIT TRANSACTION CC_UpdateEventComment 
    RAISERROR('CC_UpdateEventComment: failed to update Event.ChildComment of event %d',18,-1,@parenteventid)
    RETURN -1
  END
END
COMMIT TRANSACTION CC_UpdateEventComment
RETURN 0



GO


