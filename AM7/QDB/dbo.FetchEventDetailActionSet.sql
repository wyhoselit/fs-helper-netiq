IF OBJECT_ID ( 'dbo.FetchEventDetailActionSet', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchEventDetailActionSet]
GO



CREATE PROCEDURE [dbo].[FetchEventDetailActionSet]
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
	EXEC master..nqp_sp_try 'FetchEventDtlActionSet', @pidx OUTPUT, @stime OUTPUT

	SELECT  
		AKPName, 
		ActionMsg, 
		Status, 
		ActionStartTime, 
		ActionEndTime,
		EventID
	FROM dbo.EventDetailAction
	WHERE EventID IN ( @EventId, @EventId2, @EventId3, @EventId4, @EventId5,
		@EventId6, @EventId7, @EventId8, @EventId9, @EventId10, @EventId11 )

	IF (@@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RETURN -1
	END

	EXEC master..nqp_sp_done @pidx, @stime
	RETURN 0


GO


