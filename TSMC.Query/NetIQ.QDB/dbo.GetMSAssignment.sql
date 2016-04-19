IF OBJECT_ID ( 'dbo.GetMSAssignment', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetMSAssignment]
GO


CREATE PROCEDURE [dbo].[GetMSAssignment]
	@machineobjid int,
	@prim_uuid varbinary(255) OUTPUT, 
	@prim_name varchar(128) OUTPUT, 
	@seco_uuid varbinary(255) OUTPUT,
	@seco_name varchar(128) OUTPUT
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int, @mt int
exec master..nqp_sp_try 'GetMSAssignment', @pidx output, @stime output
DECLARE @prim_msid int
DECLARE @seco_msid int
SELECT @prim_msid = PrimaryMSID, @seco_msid = SecondaryMSID 
 FROM dbo.MSDesignation (NOLOCK)
  WHERE MachineObjID = @machineobjid
IF (@@ERROR<>0) OR (@@ROWCOUNT<>1)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('GetMSAssignment: invalid machineobjid %d',18,-1,@machineobjid)
	RETURN -1
END
IF (@prim_msid IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('GetMSAssignment: no primary ms has been assigned to machineobjid %d',18,-1,@machineobjid)
	RETURN -1
END
SELECT @prim_uuid = A.UUID, @prim_name = B.Name 
 FROM dbo.MSStatus A (NOLOCK), dbo.Object B (NOLOCK)
  WHERE A.MSID = @prim_msid 
  AND A.MachineObjID = B.ObjID
IF (@@ERROR<>0) OR (@@ROWCOUNT<>1)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('GetMSAssignment: failed to get primary ms info, machineobjid %d',18,-1,@machineobjid)
	RETURN -1
END
IF (@seco_msid IS NULL)
BEGIN
	exec master..nqp_sp_done @pidx, @stime 
	RETURN 0
END

SELECT @seco_uuid = A.UUID, @seco_name = B.Name 
 FROM dbo.MSStatus A (NOLOCK), dbo.Object B (NOLOCK)
  WHERE A.MSID = @seco_msid 
  AND A.MachineObjID = B.ObjID
IF (@@ERROR<>0) OR (@@ROWCOUNT<>1)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('GetMSAssignment: failed to get secondary ms info, machineobjid %d',18,-1,@machineobjid)
	RETURN -1
END
exec master..nqp_sp_done @pidx, @stime 
RETURN 0


GO


