IF OBJECT_ID ( 'dbo.FetchEventHistory', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchEventHistory]
GO


CREATE PROCEDURE [dbo].[FetchEventHistory]
	@evtid int
WITH ENCRYPTION
AS
  SET NOCOUNT ON
  DECLARE @stime int, @pidx int
  exec master..nqp_sp_try 'FetchEventHistory', @pidx output, @stime output

  SELECT EventID, dbo.fnLookupUserNameFromSID(UserID), Operation, Status, LogTime, ModificationTime, MachineName
	FROM dbo.EventHistory (NOLOCK)
	WHERE EventID = @evtid 
	ORDER BY ModificationTime 

  exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


