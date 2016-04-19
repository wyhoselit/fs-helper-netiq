IF OBJECT_ID ( 'dbo.GetEventIDByAJobID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetEventIDByAJobID]
GO


CREATE PROCEDURE [dbo].[GetEventIDByAJobID]
	@ajobid int,
	@eventid int output
WITH ENCRYPTION
AS

SELECT @eventid=EventID FROM dbo.EventDetail WHERE AJobID=@ajobid
IF (@@ERROR<>0)
BEGIN
  RAISERROR('GetEventIDByAJobID: invalid ajobid %d',18,-1,@ajobid)
  RETURN -1 
END
RETURN 0


GO


