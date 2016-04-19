IF OBJECT_ID ( 'dbo.GetEventStatus', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetEventStatus]
GO


CREATE Procedure [dbo].[GetEventStatus]
	@eventid  int, @status  int output
WITH ENCRYPTION
AS
SELECT @status = E.Status FROM dbo.Event E(NOLOCK)
       WHERE (E.EventID= @eventid) 
return 0


GO


