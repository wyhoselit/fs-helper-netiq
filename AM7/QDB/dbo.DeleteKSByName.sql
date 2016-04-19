IF OBJECT_ID ( 'dbo.DeleteKSByName', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteKSByName]
GO


CREATE PROCEDURE [dbo].[DeleteKSByName]
	@ksname varchar(256),
	@versid int =0xFFFF,
	@langid int=0xFFFF
WITH ENCRYPTION
AS
DECLARE @virtualksid int, @rc int, @pidx int

SELECT @virtualksid = VirtualKSID FROM dbo.VirtualKS WHERE Name = @ksname 
IF (@@ERROR<>0)
BEGIN
	RAISERROR('DeleteKSByName: select from VirtualKS failed; ksname=%s',18,-1,@ksname)
	RETURN -1
END
IF (@virtualksid IS NULL)
BEGIN
	RETURN 0
END



IF EXISTS (SELECT * FROM dbo.MonitoringPolicy WHERE VirtualKSID = @virtualksid)
BEGIN
	EXEC @rc = dbo.KSG_Delete @virtualksid  
	RETURN 0 
END
IF (@@ERROR<>0)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('DeleteKSByName: failed in IF EXISTS (SELECT * FROM dbo.MonitoringPolicy WHERE VirtualKSID = @virtualksid)',
		18,-1)
  RETURN -1
END



EXEC @rc = dbo.DeleteKS @virtualksid, @versid, @langid 
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	RAISERROR('DeleteKSByName: DeleteKS failed, ksname=%s',18,-1,@ksname)
	RETURN -1
END

RETURN 0


GO


