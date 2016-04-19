IF OBJECT_ID ( 'dbo.FetchEventDetail', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchEventDetail]
GO


CREATE PROCEDURE [dbo].[FetchEventDetail]
	@eventid int
WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int
exec master..nqp_sp_try 'FetchEventDetail', @pidx output, @stime output

SELECT NULL , D.DropKPObjID, E.MachineObjID, D.FirstOccurTime, D.UserStatusID, D.TypeObjName,
  D.Comment, D.AckTime, dbo.fnLookupUserNameFromSID(D.AckUserID), 
  CASE WHEN D.AgentMsgshort IS NOT NULL THEN DATALENGTH(D.AgentMsgshort) ELSE DATALENGTH(D.AgentMsglong) END,
  AJobID, ActionIdxString
  FROM dbo.EventDetail D WITH (NOLOCK, index=1),dbo.Event E WITH (NOLOCK, index=1)
  WHERE D.EventID = E.EventID
   AND E.Status&0x80000000=0
   AND E.EventID=@eventid

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


