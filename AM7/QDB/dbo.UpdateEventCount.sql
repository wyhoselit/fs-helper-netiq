IF OBJECT_ID ( 'dbo.UpdateEventCount', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateEventCount]
GO


CREATE PROCEDURE [dbo].[UpdateEventCount]
	@objid int,
	@Id int,	
	@amt int
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int, @mt int, @rc1 int, @rc2 int 
exec master..nq_time @mt output
exec master..nqp_sp_try 'UpdateEventCount', @pidx output, @stime output

IF NOT EXISTS (SELECT * FROM dbo.Object (NOLOCK) WHERE ObjID = @objid AND Status&0x08000000=0)
BEGIN
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
END

DECLARE @nq_debug int
DECLARE @rc int
EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	RAISERROR('failed dbo.GetGlobalPref 9999.', 18, -1)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

BEGIN TRANSACTION UpdateEventCount
SAVE TRANSACTION UpdateEventCount
IF (@Id=1)
BEGIN
	UPDATE dbo.Object SET C1EventCount= CASE WHEN C1EventCount+(@amt) > 0 THEN C1EventCount+(@amt) ELSE 0 END WHERE ObjID = @objid AND Status&0x08000000=0
	SELECT @rc1 = @@ERROR, @rc2 = @@ROWCOUNT
	GOTO CHK
END
IF (@Id=2)
BEGIN
	UPDATE dbo.Object SET C2EventCount= CASE WHEN C2EventCount+(@amt) > 0 THEN C2EventCount+(@amt) ELSE 0 END WHERE ObjID = @objid AND Status&0x08000000=0
	SELECT @rc1 = @@ERROR, @rc2 = @@ROWCOUNT
	GOTO CHK
END
IF (@Id=3)
BEGIN
	UPDATE dbo.Object SET C3EventCount= CASE WHEN C3EventCount+(@amt) > 0 THEN C3EventCount+(@amt) ELSE 0 END WHERE ObjID = @objid AND Status&0x08000000=0
	SELECT @rc1 = @@ERROR, @rc2 = @@ROWCOUNT
	GOTO CHK
END
IF (@Id=4)
BEGIN
	UPDATE dbo.Object SET C4EventCount= CASE WHEN C4EventCount+(@amt) > 0 THEN C4EventCount+(@amt) ELSE 0 END WHERE ObjID = @objid AND Status&0x08000000=0
	SELECT @rc1 = @@ERROR, @rc2 = @@ROWCOUNT
	GOTO CHK
END
CHK:
IF (@rc1 <> 0 OR @rc2 <> 1)
BEGIN 
	ROLLBACK TRANSACTION UpdateEventCount
	COMMIT TRANSACTION UpdateEventCount
	exec master..nqp_sp_error @pidx 

	RETURN -1
END



COMMIT TRANSACTION UpdateEventCount
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


