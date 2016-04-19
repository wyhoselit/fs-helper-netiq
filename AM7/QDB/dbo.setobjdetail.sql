IF OBJECT_ID ( 'dbo.setobjdetail', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[setobjdetail]
GO


CREATE PROCEDURE [dbo].[setobjdetail]
	@objid int,
	@objname varchar(128),
	@detail1 varchar(128),
	@detail2 varchar(128),
	@detail3 varchar(128),
	@detail4 varchar(128),
	@detail5 varchar(128),
	@detail6 varchar(128),
	@detail7 varchar(128),
	@detail8 varchar(128)
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int

exec master..nqp_sp_try 'setobjdetail', @pidx output, @stime output
BEGIN TRANSACTION setobjdetail
SAVE TRANSACTION setobjdetail

UPDATE dbo.Object
	SET Name = @objname,
	String1 = @detail1,
	String2 = @detail2,
	String3 = @detail3,
	String4 = @detail4,
	String5 = @detail5,
	String6 = @detail6,
	String7 = @detail7,
	String8 = @detail8
	WHERE ObjID = @objid AND Status&0x08000000=0
IF (@@ERROR <> 0) OR (@@ROWCOUNT <> 1)
BEGIN
	ROLLBACK TRANSACTION setobjdetail
	COMMIT TRANSACTION setobjdetail
	exec master..nqp_sp_error @pidx
	RAISERROR('setobjdetail: invalid or failed to update objid %d',18,-1, @objid)
	RETURN -1
END
COMMIT TRANSACTION setobjdetail
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


