IF OBJECT_ID ( 'dbo.CC_CMMGLastRetrievalTime_Event_iutr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[CC_CMMGLastRetrievalTime_Event_iutr]
GO






CREATE TRIGGER [dbo].[CC_CMMGLastRetrievalTime_Event_iutr] on dbo.CC_CMMGLastRetrievalTime_Event
WITH ENCRYPTION
FOR Update, Insert
AS



DECLARE @localmgid int
DECLARE @oldservertime int, @newservertime int
DECLARE @oldeventtime int, @neweventtime int
DECLARE @oldjobtime int, @newjobtime int

SET @oldservertime = NULL
SET @newservertime = NULL
SET @oldeventtime = NULL
SET @neweventtime = NULL
SET @oldjobtime = NULL
SET @newjobtime = NULL

SELECT @localmgid = LocalMGID FROM inserted
SELECT @oldeventtime = LastRetrievalTime_Event FROM deleted
SELECT @neweventtime = LastRetrievalTime_Event FROM inserted
IF (@oldservertime <> @newservertime)
BEGIN
	SET @oldeventtime = 0
	SET @neweventtime = 0
END
INSERT dbo.CC_CMMGLastRetrievalTimeProfile (LocalMGID, OldServerTime,NewServerTime,
	OldEventTime,NewEventTime,OldJobTime,NewJobTime)
 VALUES (@localmgid, @oldservertime, @newservertime,
	 @oldeventtime, @neweventtime, @oldjobtime, @newjobtime)



GO


