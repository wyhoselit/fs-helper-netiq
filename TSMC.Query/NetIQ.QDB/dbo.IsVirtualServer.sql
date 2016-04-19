IF OBJECT_ID ( 'dbo.IsVirtualServer', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[IsVirtualServer]
GO



CREATE Procedure [dbo].[IsVirtualServer] @ObjName varchar(128)=NULL, @ObjID int =0
WITH ENCRYPTION
AS
Begin
DECLARE @stime int, @pidx int, @retval int, @now int
EXEC master..nq_now @now output
exec master..nqp_sp_try 'IsVirtualServer', @pidx output, @stime output

	IF @ObjName is Not Null
		IF EXISTS(Select * From dbo.Object Where 
			TypeID in (Select TypeID from fnListAllMachineType( 2)) And Name = @ObjName)
			Set @retval = 1
		ELSE 
			Set @retval = 0
	Else
	  IF @ObjID <> 0 
		IF EXISTS(Select * From dbo.Object Where 
			TypeID in (Select TypeID from fnListAllMachineType( 2)) And ObjID = @ObjID) 
			Set @retval = 1
		ELSE 
			Set @retval = 0
	  ELSE
	  Begin
		RAISERROR('IsVirtualServer: Failed to validate Virtual Server as ObjectID and ObjName are NULL.', 18, -1)
		exec master..nqp_sp_error @pidx
		RETURN -1	
	  End
	
	exec master..nqp_sp_done @pidx
	Return @retval
End


GO


