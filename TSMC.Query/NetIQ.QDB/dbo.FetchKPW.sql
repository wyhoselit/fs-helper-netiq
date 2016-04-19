IF OBJECT_ID ( 'dbo.FetchKPW', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchKPW]
GO


CREATE PROCEDURE [dbo].[FetchKPW]
	@machineobjid int,
	@netiqpwd varbinary(255) output,
	@sapwd varbinary(255) output,
	@smspwd varbinary(255) output,
	@exchprofile varbinary(255) output,
	@exchmailbox varbinary(255) output
WITH ENCRYPTION
AS
DECLARE @rc int, @t2 varbinary(255), @t3 varbinary(255)
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchKPW', @pidx output, @stime output

SELECT @netiqpwd=NULL, @sapwd=NULL, @smspwd=NULL, @exchprofile=NULL, @exchmailbox=NULL

IF EXISTS (SELECT * FROM dbo.KPW WHERE MachineObjID=@machineobjid AND Label='sql' AND SubLabel='sa')
BEGIN
	IF (@@ERROR<>0)
		GOTO OVEROUT
  EXEC @rc = dbo.FetchKPWex @machineobjid, 'sql', 'sa', @sapwd out, @t2 out, @t3 out
  IF (@rc <> 0) GOTO OVEROUT
END
IF (@@ERROR<>0)
	GOTO OVEROUT

IF EXISTS (SELECT * FROM dbo.KPW WHERE MachineObjID=@machineobjid AND Label='sql' AND SubLabel='netiq')
BEGIN
	IF (@@ERROR<>0)
	BEGIN
		GOTO OVEROUT
	END
  EXEC @rc = dbo.FetchKPWex @machineobjid, 'sql', 'netiq', @netiqpwd out, @t2 out, @t3 out
  IF (@rc <> 0) GOTO OVEROUT
END
IF (@@ERROR<>0)
	GOTO OVEROUT

IF EXISTS (SELECT * FROM dbo.KPW WHERE MachineObjID=@machineobjid AND Label='sms' AND SubLabel='sa')
BEGIN
	IF (@@ERROR<>0)
		GOTO OVEROUT
  EXEC @rc = dbo.FetchKPWex @machineobjid, 'sms', 'sa', @smspwd out, @t2 out, @t3 out
  IF (@rc <> 0) GOTO OVEROUT
END
IF (@@ERROR<>0)
	GOTO OVEROUT

IF EXISTS (SELECT * FROM dbo.KPW WHERE MachineObjID=@machineobjid AND Label='exch' AND SubLabel='netiq')
BEGIN
	IF (@@ERROR<>0)
		GOTO OVEROUT
  EXEC @rc = dbo.FetchKPWex @machineobjid, 'exch', 'netiq', @exchmailbox out, @exchprofile out, @t3 out
  IF (@rc <> 0) GOTO OVEROUT
END
IF (@@ERROR<>0)
	GOTO OVEROUT

exec master..nqp_sp_done @pidx, @stime
RETURN 0

OVEROUT:
exec master..nqp_sp_error @pidx
RAISERROR('FetchKPW: failed to get kpw entry for machineobjid %d', 18, -1, @machineobjid)
RETURN -1


GO


