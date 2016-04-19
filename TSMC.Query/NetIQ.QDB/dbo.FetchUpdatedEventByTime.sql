IF OBJECT_ID ( 'dbo.FetchUpdatedEventByTime', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchUpdatedEventByTime]
GO


CREATE Procedure [dbo].[FetchUpdatedEventByTime]
        @time int = 0  
WITH ENCRYPTION
AS
IF (@time = 0)
BEGIN
  RAISERROR('FetchUpdatedEventByTime: @time is 0',18,-1)
  RETURN -1  
END
SELECT E.EventID,
       E.Occurrence,
       E.Status
       FROM dbo.Event E(NOLOCK)
       WHERE (E.ModificationTime > @time-2)
       and (E.ParentEventID IS NOT NULL)
       ORDER BY E.ModificationTime Asc
IF (@@ERROR<>0)
BEGIN 
  RAISERROR('FetchUpdatedEventByTime failed in select from Event. modtime larger than %d',18,-1,@time)
  RETURN -1
END
RETURN 0
 


GO


