IF OBJECT_ID ( 'dbo.FetchEvent', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchEvent]
GO


CREATE PROCEDURE [dbo].[FetchEvent]
	@eventid int
WITH ENCRYPTION
AS
SELECT JobID,Status,LastOccurTime,ObjID,MachineName,
  KPName,Severity,EventMsg,Occurrence, DepJobID
  FROM dbo.Event (NOLOCK)
  WHERE EventID=@eventid AND Status&0x80000000=0
IF (@@ROWCOUNT<>1 OR @@ERROR<>0)
BEGIN 
  RAISERROR('FetchEvent: invalid eventid %d',18,-1,@eventid)
  RETURN -1
END
RETURN 0


GO


