IF OBJECT_ID ( 'dbo.FetchEventDetailSet', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchEventDetailSet]
GO

CREATE  PROCEDURE [dbo].[FetchEventDetailSet]
	@MsgSize int ,
	@EventId int = null ,
	@EventId2 int = null ,
	@EventId3 int = null ,
	@EventId4 int = null ,
	@EventId5 int = null ,
	@EventId6 int = null ,
	@EventId7 int = null ,
	@EventId8 int = null ,
	@EventId9 int = null ,
	@EventId10 int = null ,
	@EventId11 int = null

WITH ENCRYPTION
AS
	
	
	DECLARE @pidx int, @stime int
	
	EXEC master..nqp_sp_try 'FetchEventDetailSet', @pidx OUTPUT, @stime OUTPUT

	SELECT 	NULL, 
		D.DropKPObjID, 
		E.MachineObjID, 
		D.FirstOccurTime, 
		D.UserStatusID, 
		D.TypeObjName,
	        D.Comment, 
		D.AckTime, 
		dbo.fnLookupUserNameFromSID(D.AckUserID), 
		CASE 
			WHEN D.AgentMsgshort IS NULL THEN D.AgentMsglong
			ELSE 
				CASE 
					WHEN DATALENGTH(D.AgentMsgshort) > @MsgSize THEN D.AgentMsglong
	                                ELSE D.AgentMsgshort 
                                END
		END AS EventMsg,
	        AJobID, 
		ActionIdxString,
		D.EventID
	FROM dbo.EventDetail D WITH (NOLOCK),dbo.Event E WITH (NOLOCK)
	WHERE D.EventID = E.EventID
	AND E.Status&0x80000000=0
	AND E.EventID IN ( @EventId, @EventId2, @EventId3, @EventId4, @EventId5,
		@EventId6, @EventId7, @EventId8, @EventId9, @EventId10, @EventId11 )

	IF (@@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RETURN -1
	END

	EXEC master..nqp_sp_done @pidx, @stime

	RETURN 0


GO


