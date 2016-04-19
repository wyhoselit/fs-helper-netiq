IF OBJECT_ID ( 'dbo.ClusterDeletePNData', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[ClusterDeletePNData]
GO

Create Procedure [ClusterDeletePNData]
WITH ENCRYPTION
As
Begin
Set NOCOUNT ON
Declare @nodelen int, @NodeList nvarchar(4000), @retcode int, @len int, @NodeID int, @rc int
Create Table #NodeInfo (NodeList nvarchar(4000))
Declare @PNodeList Table(PNode nvarchar(4000))

DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'ClusterDeletePNData', @pidx output, @stime output

Declare @tmpData Table (DataID int)
IF Exists (Select * From dbo.ArchiveDataHeader Where Status & 0x00000001 = 0x00000001)
BEGIN
	Insert into @tmpData 
		Select DataID From dbo.ArchiveDataHeader Where Status & 0x00000001 = 0x00000001	
	Delete dbo.ArchiveData Where DataID in (Select DataID From @tmpData )
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('ClusterDeletePNData: failed to clean physical node related data from ArchiveData Table',18,-1)
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
	Else
		Delete dbo.ArchiveDataHeader Where DataID in (Select DataID From @tmpData )

	Delete dbo.Data Where DataID in (Select DataID From @tmpData )
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('ClusterDeletePNData: failed to clean physical node related data from ArchiveData Table',18,-1)
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
	ELSE
		Delete dbo.DataHeader Where DataID in (Select DataID From @tmpData )

END

	

exec master..nqp_sp_done @pidx
End


GO


