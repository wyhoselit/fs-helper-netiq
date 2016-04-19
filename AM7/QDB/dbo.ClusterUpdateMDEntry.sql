IF OBJECT_ID ( 'dbo.ClusterUpdateMDEntry', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[ClusterUpdateMDEntry]
GO


CREATE PROCEDURE [dbo].[ClusterUpdateMDEntry]
	@NodeID int,
 	@VMObjID int


WITH ENCRYPTION
AS
BEGIN

DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'ClusterUpdateMDEntry', @pidx output, @stime output
Declare @nodelen int, @rc int,
	@NodeList nvarchar(4000), 
	@MDfront1 nvarchar(4000), 
	@MDfront2 nvarchar(4000), 
	@retcode int, @len int,
	@VM	nvarchar(10)
Set @VM = Cast(@VMObjID AS nvarchar)

Create Table #PNNodeInfo (NodeList nvarchar(4000))
Insert INTO #PNNodeInfo (NodeList)  Exec dbo.GetClusterNodesMProperty @NodeID
if (@@ROWCOUNT =1)
BEGIN		
	Select @NodeList = NodeList From #PNNodeInfo 
	Set @nodelen = Len (@NodeList)
	IF @VM=@NodeList
	Begin
		Exec @rc =dbo.SetClusterNodesMProperty  @NodeID, NULL
		if (@@ERROR <> 0 OR @rc <>0 )
		BEGIN
			RAISERROR('ClusterUpdateMDEntry: Failed to update Metadata for (%d NULL)',18,-1,@NodeID)
			exec master..nqp_sp_error @pidx
			RETURN -2
		END	

		exec master..nqp_sp_done @pidx
		Return @rc
	End
	Set @len =CharIndex ( @VM, @NodeList)

	IF (@len > 0 AND @len is not null)
	Begin

		if (@len + Len(@VM)>=@nodelen)
			Select @MDfront1 = LEFT( @NodeList, @len-1- Len(N'[$delimiter$]')) ,
				@MDfront2 = ''
		Else
			
			Select @MDfront1 = LEFT( @NodeList, @len-1) ,
				@MDfront2 = Right( @NodeList, @nodelen- (@len + Len(N'[$delimiter$]') + Len(@VM)-1 ) )

		Set @NodeList = @MDfront1 + @MDfront2 

		
		Exec @rc =dbo.SetClusterNodesMProperty  @NodeID, @NodeList
		if (@@ERROR <> 0 OR @rc <>0 )
		BEGIN
			RAISERROR('ClusterUpdateMDEntry: Failed to update Metadata for (%d %d)',18,-1,@NodeID, @VMObjID)
			exec master..nqp_sp_error @pidx
			RETURN -2
		END	

		exec master..nqp_sp_done @pidx
		Return @rc
	End
	ELSE 
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('ClusterUpdateMDEntry: %d not found in Cluster Metadata for %d',18,-1, @VMObjID, @NodeID)
		RETURN -1
	END


End


END





GO


