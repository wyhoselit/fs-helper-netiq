IF OBJECT_ID ( 'dbo.UpdateObjEventCount', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateObjEventCount]
GO


CREATE PROCEDURE [dbo].[UpdateObjEventCount]
	@machineobjid int,
	@typename varchar(40),	
	@objname varchar(128),	
	@Id int,		
	@amt int
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int, @mt int, @objid int, @rc int
exec master..nq_time @mt output
exec master..nqp_sp_try 'UpdateObjEventCount', @pidx output, @stime output


SELECT @objid=ObjID
	FROM dbo.Object O, dbo.ObjectType T
	WHERE O.RootMachineObjID=@machineobjid AND O.Name=@objname AND O.TypeID=T.TypeID AND T.Name=@typename AND O.Status&0x08000000=0
IF (@@ROWCOUNT <> 1 OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('UpdateObjEventCount: invalid object %s of type %s', 18, -1, @objname, @typename)
	RETURN -1
END
EXEC @rc = dbo.UpdateEventCount @objid, @Id, @amt
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('UpdateObjEventCount: failed to update object %s of type %s', 18, -1,
		@objname, @typename)
	RETURN -1
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


