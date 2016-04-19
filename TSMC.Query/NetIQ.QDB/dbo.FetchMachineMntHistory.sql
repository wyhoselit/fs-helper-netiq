IF OBJECT_ID ( 'dbo.FetchMachineMntHistory', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchMachineMntHistory]
GO


CREATE PROCEDURE [dbo].[FetchMachineMntHistory]
	@mcmachineobjid int
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchMachineMntHistory', @pidx output, @stime output
SET NOCOUNT ON

SELECT dbo.fnLookupUserNameFromSID(UserID), MCMachineName, Operation, LogTime, MntType, MntLevel
	FROM dbo.MachineMntHistory (NOLOCK)
	WHERE MCMachineObjID  = @mcmachineobjid 
	ORDER BY LogTime  
IF (@@ERROR <> 0)
BEGIN
  RAISERROR('FetchMachineMntHistory: Failed to retrieve MachineMntHistory for mcmachineobjid= %d',18,-1,@mcmachineobjid)
  exec master..nqp_sp_error @pidx
  RETURN -1
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


