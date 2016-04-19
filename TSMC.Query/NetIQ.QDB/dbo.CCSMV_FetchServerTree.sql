IF OBJECT_ID ( 'dbo.CCSMV_FetchServerTree', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CCSMV_FetchServerTree]
GO




CREATE PROCEDURE [dbo].[CCSMV_FetchServerTree]
	@SrvIDs ntext,
	@MachID nvarchar(256)=null
WITH ENCRYPTION
AS
SET NOCOUNT ON
Declare @cmd nvarchar(3000)
Declare @rc int
Declare @ParmDefinition nvarchar(256)

DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CCSMV_FetchServerTree', @pidx output, @stime output

If (@MachID IS null)
	Set @cmd = 'Declare @idoc int' + char(13)
		+  'Exec sp_xml_preparedocument @idoc OUTPUT, @SrvID1' + char(13)
		+  'Select O.ObjID, O.[Name], OT.[Name], V.ParentObjID, O.RootMachineObjID, O.RootSrvObjID, V.IconID' + char(13)
		+  'From Object As O Join ViewHierarchy As V On O.ObjID = V.ObjID Join ObjectType As OT On O.TypeID = OT.TypeID' + char(13)
		+  'Where V.ViewID = 0 And (O.RootSrvObjID In (Select ID From OPENXML(@idoc, ''/ROOT/Object'', 1) With (ID int))) And  O.Status & 0x08000000 = 0' + char(13)
		+ 'Exec sp_xml_removedocument @idoc'
ELSE
	Set @cmd = 'Declare @idoc int' + char(13)
		+  'Exec sp_xml_preparedocument @idoc OUTPUT, @SrvID1' + char(13)
		+  'Select O.ObjID, O.[Name], OT.[Name], V.ParentObjID, O.RootMachineObjID, O.RootSrvObjID, V.IconID' + char(13)
		+  'From Object As O Join ViewHierarchy As V On O.ObjID = V.ObjID Join ObjectType As OT On O.TypeID = OT.TypeID' + char(13)
		+  'Where V.ViewID = 0 And (O.RootSrvObjID In (Select ID From OPENXML(@idoc, ''/ROOT/Object'', 1) With (ID int)) Or (O.ObjID ='+ @MachID +')) And  O.Status & 0x08000000 = 0' + char(13)
		+ 'Exec sp_xml_removedocument @idoc'

Set @ParmDefinition = N'@SrvID1 ntext'

EXEC @rc = sp_executesql @cmd, @ParmDefinition, @SrvID1 = @SrvIDs
IF (@rc <> 0)Or (@@error <>0)	
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CCSMV_FetchServerTree: failed ',18,-1)
	RETURN -1
END


exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


