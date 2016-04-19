IF OBJECT_ID ( 'dbo.UpdateArchDataPreserveList', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateArchDataPreserveList]
GO



CREATE Procedure dbo.UpdateArchDataPreserveList
WITH ENCRYPTION
AS
Declare @pidx int
Declare @stime int
exec master..nqp_sp_try 'UpdateArchDataPreserveList', @pidx output, @stime output

Begin Transaction UpdateDataPreserverList
SAVE TRANSACTION UpdateDataPreserverList
Insert Into dbo.ArchiveDataPreserveList
	Select DataID,HiddenLegend, 0 From dbo.ArchiveDataHeader Where DataID Not In
	(Select distinct DataID From dbo.ArchiveDataPreserveList)
IF (@@ERROR<>0)
BEGIN    
	ROLLBACK TRANSACTION UpdateArchDataPreserveList
	COMMIT TRANSACTION UpdateArchDataPreserveList
	exec master..nqp_sp_error @pidx
	RAISERROR('UpdateArchDataPreserveList: failed to insert into ArchiveDataPreserveList',18,-1)
	RETURN -1
END

Update a
	Set a.Preserve = b.Active
	From dbo.ArchiveDataPreserveList a 
	Inner Join
	dbo.ArchiveDataPreserveLegend b
	On a.HiddenLegend like b.HiddenLegend
IF (@@ERROR<>0)
BEGIN    
	ROLLBACK TRANSACTION UpdateArchDataPreserveList
	COMMIT TRANSACTION UpdateArchDataPreserveList
	exec master..nqp_sp_error @pidx
	RAISERROR('UpdateArchDataPreserveList: failed to update ArchiveDataPreserveList',18,-1)
	RETURN -1
END
Commit Transaction UpdateArchDataPreserveList
exec master..nqp_sp_done @pidx, @stime

Return 0



GO


