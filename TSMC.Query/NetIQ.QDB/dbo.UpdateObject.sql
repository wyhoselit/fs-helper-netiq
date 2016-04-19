IF OBJECT_ID ( 'dbo.UpdateObject', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateObject]
GO


CREATE PROCEDURE [dbo].[UpdateObject]
	@objid int, @name varchar(128 ), @typeid int,
	@discoverytime int, @status int, @proxy int,
	@rootmachineobjid int,
	@string1 varchar(128),@string2 varchar(128),
	@string3 varchar(128),@string4 varchar(128),
	@string5 varchar(128),@string6 varchar(128),
	@string7 varchar(128),@string8 varchar(128)
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @stime int, @pidx int, @mt int
exec master..nq_time @mt output
exec master..nqp_sp_try 'UpdateObject', @pidx output, @stime output

BEGIN TRANSACTION UpdateObject
SAVE TRANSACTION UpdateObject
UPDATE dbo.Object
	SET Name = @name, TypeID = @typeid, DiscoveryTime = @discoverytime,
	Status = @status, Proxy = @proxy, RootMachineObjID = @rootmachineobjid,
	String1 = @string1, String2 = @string2, String3 = @string3,
	String4 = @string4, String5 = @string5, String6 = @string6,
	String7 = @string7, String8 = @string8
	WHERE ObjID = @objid AND Status&0x08000000=0
IF (@@ERROR <> 0 OR @@ROWCOUNT <> 1)
BEGIN
	ROLLBACK TRANSACTION UpdateObject
	COMMIT TRANSACTION UpdateObject
	exec master..nqp_sp_error @pidx
	RAISERROR('UpdateObject: invalid or failed with objid=%d',18,-1,@objid)
	RETURN -1
END

COMMIT TRANSACTION UpdateObject
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


