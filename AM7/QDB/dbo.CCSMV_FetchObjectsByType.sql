IF OBJECT_ID ( 'dbo.CCSMV_FetchObjectsByType', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CCSMV_FetchObjectsByType]
GO




CREATE PROCEDURE [dbo].[CCSMV_FetchObjectsByType]
	@MGID nvarchar(128),
	@ObjType nvarchar(128),
	@DataSourceName nvarchar(512)
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CCSMV_FetchObjectsByType', @pidx output, @stime output

select @DataSourceName As DataSourceName, O.ObjID, O.[Name], T.[Name] As ObjectType,  O.RootMachineObjID, O.RootSrvObjID, T.IconID, O1.[Name] As Computer, OP.ValueStr
from Object As O Join ObjectType As T On O.TypeID=T.TypeID
Join ObjectProp As OP On OP.ObjID = O.ObjID
Join Object As O1 On O.RootMachineObjID = O1.ObjID
where (O.RootSrvObjID In
	(select S.SrvObjID from CC_ManagementGroup As MG
	Join CC_MGServer As S On MG.LocalMGID = S.LocalMGID
	where MGGUID = @MGID)
	Or O.RootSrvObjID = O.RootMachineObjID)
And T.[Name] = @ObjType
And OP.[Name] = 'FullObjPath'


exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


