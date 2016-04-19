IF OBJECT_ID ( 'dbo.QLogoff', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[QLogoff]
GO


CREATE PROCEDURE [dbo].[QLogoff]
	@machineobjid int,
	@type int,
	@machinename varchar(128 ),
	@endpoint int = NULL
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @oldstatus int, @dummy int, @mt int, @now int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'QLogoff', @pidx output, @stime output

BEGIN TRANSACTION QLogoff
SAVE TRANSACTION QLogoff

SELECT @oldstatus=1 FROM dbo.Object (TABLOCKX) 
exec master..nq_time @mt output
exec master..nq_now @now output

SELECT @machinename=UPPER(@machinename)

IF (@type = 2 )
BEGIN
  UPDATE dbo.Object SET  
			Status = Status &
	CASE @type
		WHEN 1  THEN 0xFFFFFFEE 
		WHEN 2  THEN 0xFFFFFFDD 
		ELSE 0xFFFFFFFF 
	END
    WHERE ObjID = @machineobjid AND Name=@machinename

  IF (@@ERROR <> 0)
  BEGIN
    ROLLBACK TRANSACTION QLogoff
    COMMIT TRANSACTION QLogoff
    exec master..nqp_sp_error @pidx
    RAISERROR('QLogoff: failed to update Object table for machine %s',18,-1,@machinename)
    RETURN -1
  END
END

IF (@endpoint IS NULL)
  DELETE FROM dbo.Logon WHERE UserID=SUSER_SID() AND MachineName=@machinename AND Type=@type AND EndPoint IS NULL
ELSE
  DELETE FROM dbo.Logon WHERE UserID=SUSER_SID() AND MachineName=@machinename AND Type=@type AND EndPoint=@endpoint

IF (@@ERROR <> 0)
BEGIN
  ROLLBACK TRANSACTION QLogoff
  COMMIT TRANSACTION QLogoff
  exec master..nqp_sp_error @pidx
  RAISERROR('QLogoff: failed to remove from Logon table for machine %s',18,-1,@machinename)
  RETURN -1
END

IF (@endpoint IS NULL)
  DELETE dbo.DataLogon WHERE MachineName=@machinename AND EndPoint IS NULL
ELSE
  DELETE dbo.DataLogon WHERE MachineName=@machinename AND EndPoint=@endpoint

IF (@@ERROR <> 0)
BEGIN
  ROLLBACK TRANSACTION QLogoff
  COMMIT TRANSACTION QLogoff
  exec master..nqp_sp_error @pidx
  RAISERROR('QLogoff: failed to remove from DataLogon table for machine %s',18,-1,@machinename)
  RETURN -1
END


INSERT dbo.QLogonoffHistory(UserID, Type, MachineName, OnoffType, LogTime)
      VALUES(SUSER_SID(), @type, @machinename, 2, @now)
IF (@@ERROR <> 0)
BEGIN
  ROLLBACK TRANSACTION QLogoff
  COMMIT TRANSACTION QLogoff
  exec master..nqp_sp_error @pidx
  RAISERROR('QLogoff: failed to add QLogonoffHistory entry for machine %s',18,-1,@machinename)
  RETURN -1
END  

COMMIT TRANSACTION QLogoff  
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


