IF OBJECT_ID ( 'dbo.FetchNewEventByIDOrNumber', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchNewEventByIDOrNumber]
GO


CREATE Procedure [dbo].[FetchNewEventByIDOrNumber]
        @eventid int = 0,
        @mostrecentevents int = 0
WITH ENCRYPTION
AS

IF (@eventid = 0) and (@mostrecentevents = 0)
BEGIN
  RAISERROR('FetchNewEventByIDOrNumber: both eventid and number of most recent events are 0',18,-1)
  RETURN -1
END

IF (@eventid <> 0)  
BEGIN
 	SET ROWCOUNT @mostrecentevents
	SELECT  E.ParentEventID, 
		E.EventID, 
		E.JobID, 
		E.MachineName, 
		E.KPName, 
		E.Severity, 
		E.Status, 
		E.EventMsg,
		E.LastOccurTime,
		E.Occurrence,
		D.FirstOccurTime,
		D.AgentMsgshort,
		D.AgentMsglong
		FROM dbo.Event E(NOLOCK) , 
		dbo.EventDetail D(NOLOCK) 
	  	WHERE (E.EventID = D.EventID)
		and (E.Status&0x80000000=0) 
		and (E.EventID > @eventid)
	        and (E.ParentEventID IS NOT NULL)
	        ORDER BY E.EventID Asc
	IF (@@ERROR<>0)
	BEGIN 
	  SET ROWCOUNT 0
	  RAISERROR('FetchNewEventByIDOrNumber: failed in select from Event and EventDetail: eventid larger than %d',18,-1,@eventid)
	  RETURN -1
	END
	SET ROWCOUNT 0
END
ELSE 
BEGIN
 	SET ROWCOUNT @mostrecentevents
	SELECT  E.ParentEventID, 
		E.EventID, 
		E.JobID, 
		E.MachineName, 
		E.KPName, 
		E.Severity, 
		E.Status, 
		E.EventMsg,
		E.LastOccurTime,
		E.Occurrence,
		D.FirstOccurTime,
		D.AgentMsgshort,
		D.AgentMsglong
		FROM dbo.Event E(NOLOCK) , 
		dbo.EventDetail D(NOLOCK) 
	  	WHERE (E.EventID = D.EventID)
		and (E.Status&0x80000000=0) 
	        and (E.ParentEventID IS NOT NULL)
	        ORDER BY E.EventID Desc
	IF (@@ERROR<>0)
	BEGIN 
	  RAISERROR('FetchNewEventByIDOrNumber: failed in select from Event and EventDetail: eventid larger than %d',18,-1,@eventid)
	  RETURN -1
	END
END




RETURN 0
 


GO


