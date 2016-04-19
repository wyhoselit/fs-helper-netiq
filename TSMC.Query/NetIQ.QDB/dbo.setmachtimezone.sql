IF OBJECT_ID ( 'dbo.setmachtimezone', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[setmachtimezone]
GO


CREATE PROCEDURE [dbo].[setmachtimezone]
	@machinename varchar(128),
	@machineobjid int,
	@timezone int,
	@daylight int,
	@activetimezone int
WITH ENCRYPTION
AS
DECLARE @id int, @now int, @mt int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'setmachtimezone', @pidx output, @stime output


IF (@machinename IS NOT NULL)
BEGIN
  SELECT @machinename = UPPER(@machinename)

  
  SELECT @machineobjid = ObjID 
   FROM dbo.Object O, dbo.fnListAllMachineType(0) f
    WHERE Name=@machinename 
	 AND O.TypeID=f.TypeID
	 AND O.Status&0x08000000=0
  IF (@@ROWCOUNT <> 1)
  BEGIN
    exec master..nqp_sp_error @pidx
    RAISERROR('setmachtimezone: invalid machinename %s',18,-1,@machinename)
    RETURN -1
  END
END


UPDATE dbo.machineinfo
  SET daylight = @daylight
  WHERE objid = @machineobjid
IF (@@ERROR<>0)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('setmachtimezone: failed to update machineinfo.daylight for machineobjid %d',18,-1,@machineobjid)
  RETURN -1
END

IF NOT EXISTS (SELECT id FROM dbo.timezone WHERE id=(SELECT MAX(id) FROM dbo.timezone WHERE objid=@machineobjid) AND activebias=@activetimezone)
BEGIN 
	IF (@@ERROR <> 0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('setmachtimezone: failed in IF NOT EXISTS (SELECT id FROM dbo.timezone WHERE id=(SELECT MAX...',
			18,-1)
		RETURN -1
	END

  EXEC master..nq_time @mt out
  EXEC master..nq_now @now out
  INSERT dbo.timezone (objid,time,bias,activebias,mt) VALUES (@machineobjid,@now,@timezone,@activetimezone,@mt)
  IF (@@ERROR<>0)
  BEGIN
    exec master..nqp_sp_error @pidx
    RAISERROR('setmachinetimezone: failed to insert timezone for machineobjid %d',18,-1,@machineobjid)
    RETURN -1
  END
END
IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('setmachtimezone: failed in IF NOT EXISTS (SELECT id FROM dbo.timezone WHERE id=(SELECT MAX...',
		18,-1)
	RETURN -1
END





Declare @nodelen int, @NodeList nvarchar(4000), @retcode int, @len int, @NodeID int
Create Table #NodeInfo (NodeList nvarchar(4000))
Insert INTO #NodeInfo (NodeList)  Exec dbo.GetClusterNodesMProperty @machineobjid	

IF (@@ROWCOUNT > 0)
 IF Exists (Select * From dbo.Object Where ObjID =@machineobjid And Status & 0x01000000 = 0 )
   BEGIN		
	Select @nodelen = DataLength(NodeList) from #NodeInfo  
	Select @NodeList = NodeList From #NodeInfo
	Set @nodelen = Len (@NodeList)
	Set @len =CharIndex ( N'[$delimiter$]' , @NodeList)

	While (@len > 0 AND @len is not null)
	Begin
		Select @NodeID = Cast(LEFT( @NodeList, @len-1) AS int)
		Exec @retcode = dbo.setmachtimezone NULL,@NodeID, @timezone, @daylight,@activetimezone
		IF (@@ERROR<>0)
		BEGIN
			RAISERROR('setmachtimezone: failed to Update timezone for virtual machine %d',18,-1,@NodeID)
			RETURN -1
		END
		Set @NodeList = Right( @NodeList, @nodelen- (@len+12))
		Set @len =CharIndex ( N'[$delimiter$]' , @NodeList)
		Set @nodelen = Len (@NodeList)
	End

	Select @NodeID = Cast(@NodeList AS int)
	Exec @retcode = dbo.setmachtimezone NULL,@NodeID, @timezone, @daylight,@activetimezone
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('setmachtimezone: failed to Update timezone for virtual machine %d',18,-1,@NodeID)
		RETURN -1
	END
		
   End
drop table #NodeInfo

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


