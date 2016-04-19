IF OBJECT_ID ( 'dbo.CC_FetchMasterViewAndSvrGrps', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_FetchMasterViewAndSvrGrps]
GO


CREATE PROCEDURE [dbo].[CC_FetchMasterViewAndSvrGrps]
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_FetchMasterViewAndSvrGrps', @pidx output, @stime output

Create Table #viewsrvgroup
(ViewID int,
 ObjID int, 
 TypeID int,
 Name varchar(255),
 ParentObjID int)

Insert #viewsrvgroup select v.ViewID, vh.ObjID, 0 As 'TypeID', o.Name, vh.ParentObjID
	from dbo.Views v, dbo.ViewHierarchy vh, dbo.Object o
	where vh.ParentObjID IS NULL
	and vh.ViewID = v.ViewID
	and vh.ObjID  = o.ObjID
	and vh.Status & 0x08000000 = 0
	and o.Status & 0x08000000 = 0
	and v.Status & 0x08000000 = 0
	and (v.ViewID = 0    Or v.MapID = 0)
	and v.ViewType IS NULL 

IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_FetchMasterViewAndSvrGrps: failed to insert views(master and snapshot mapid = 0). ',18,-1)
	RETURN -1
END


Insert #viewsrvgroup select vh.ViewID, vh.ObjID, 1 As 'TypeID', o.Name, vh.ParentObjID
	from dbo.ViewServerObject vso, dbo.ViewHierarchy vh, dbo.Object o, #viewsrvgroup t
	where vso.SrvObjID = vh.ObjID
	and vso.MachObjID IS NULL
	and vh.ObjID = o.ObjID
	and  vso.Status & 0x08000000 = 0
	and   vh.Status & 0x08000000 = 0
	and    o.Status & 0x08000000 = 0
	and vh.ViewID = t.ViewID
	
IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_FetchMasterViewAndSvrGrps: failed to insert server groups belong to master and snapshot (mapid = 0). ',18,-1)
	RETURN -1
END

Select ViewID, ObjID, TypeID, Name , ParentObjID From #viewsrvgroup

exec master..nqp_sp_done @pidx, @stime
RETURN 0



GO


