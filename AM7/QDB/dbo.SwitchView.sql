IF OBJECT_ID ( 'dbo.SwitchView', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[SwitchView]
GO


CREATE PROCEDURE [dbo].[SwitchView]
	@machinename varchar(128 ),
	@type int,
	@newviewid int
WITH ENCRYPTION
AS
DECLARE @username varchar(255)
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'SwitchView', @pidx output, @stime output



IF NOT EXISTS (SELECT * FROM dbo.Views WHERE ViewID=@newviewid)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('SwitchView: invalid viewid %d',18,-1,@newviewid)
  RETURN -1
END
IF (@@ERROR <> 0)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('SwitchView: SELECT * FROM dbo.Views WHERE ViewID= %d failed.',18,-1,@newviewid)
  RETURN -1
END
SELECT @machinename=UPPER(@machinename), @username=USER_NAME()
UPDATE dbo.Logon
  SET ViewID = @newviewid
  WHERE UserID=SUSER_SID() AND MachineName=@machinename AND Type=@type
IF (@@ROWCOUNT <> 1 OR @@ERROR<>0)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('SwitchView: failed to switch db user %s, machine %s, type %d to view %d',
    18, -1, @username, @machinename, @type, @newviewid)
  RETURN -1 
END 

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


