IF OBJECT_ID ( 'dbo.FetchMachineName', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchMachineName]
GO




CREATE PROCEDURE [dbo].[FetchMachineName]
		@objid int, @name varchar(128 ) output
WITH ENCRYPTION
AS
  SET NOCOUNT ON
  DECLARE @stime int, @pidx int
  exec master..nqp_sp_try 'FetchMachineName', @pidx output, @stime output

  SELECT @name=Name
  FROM dbo.Object (TABLOCK)
  WHERE ObjID = @objid
	AND TypeID IN (SELECT TypeID from dbo.fnListAllMachineType(0) )
	
	AND Status&0x08000000=0
  IF (@@ROWCOUNT <> 1)
  BEGIN
    exec master..nqp_sp_error @pidx
    RAISERROR('FetchMachineName: invalid objid %d', 18, -1, @objid)
    RETURN -1
  END
  exec master..nqp_sp_done @pidx, @stime
  RETURN 0


GO


