IF OBJECT_ID ( 'dbo.GetPhysicalNodeList', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetPhysicalNodeList]
GO

Create Procedure [GetPhysicalNodeList]
 ( @machineobjid int)
WITH ENCRYPTION
As
Begin
Set NOCOUNT ON
Declare @nodelen int, @NodeList nvarchar(4000), @retcode int, @len int, @NodeID int, @rc int
Create Table #NodeInfo (NodeList nvarchar(4000))
Declare @PNodeList Table(PNode nvarchar(4000))

DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'GetPhysicalNodeList', @pidx output, @stime output

Set @rc =0
IF NOT Exists (Select * From dbo.Object Where ObjID =@machineobjid And Status & 0x01000000 = 0x01000000 )
BEGIN
	RAISERROR('GetPhysicalNodeList: %d is not a VirtualMachine',18,-1,@machineobjid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END
	

Insert INTO #NodeInfo (NodeList)  Exec dbo.GetClusterNodesMProperty @machineobjid

IF (@@ROWCOUNT > 0)
   BEGIN		
	Select @nodelen = DataLength(NodeList) from #NodeInfo  
	Select @NodeList = NodeList From #NodeInfo
	Set @nodelen = Len (@NodeList)
	Set @len =CharIndex ( N'[$delimiter$]' , @NodeList)

	While (@len > 0 AND @len is not null)
	Begin
		Select @NodeID = Cast(LEFT( @NodeList, @len-1) AS int)
		Insert @PNodeList(PNode) Values(@NodeID)
		IF (@@ERROR<>0)
		BEGIN
			RAISERROR('GetPhysicalNodeList: failed to Update @PNodelist for virtual machine %d with %d',18,-1,@machineobjid, @NodeID)
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
		Set @NodeList = Right( @NodeList, @nodelen- (@len+12))
		Set @len =CharIndex ( N'[$delimiter$]' , @NodeList)
		Set @nodelen = Len (@NodeList)
	End

	Select @NodeID = Cast(@NodeList AS int)
	Insert @PNodeList(PNode) Values(@NodeID)
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('GetPhysicalNodeList: failed to Update @PNodelist for virtual machine %d with %d',18,-1,@machineobjid, @NodeID)
		exec master..nqp_sp_error @pidx
		RETURN -1
	END		
   End

Select @rc = count(*) from @PNodeList
Select dbo.fnGetObjNameFromID(PNode) from @PNodeList
exec master..nqp_sp_done @pidx
RETURN @rc
End


GO


