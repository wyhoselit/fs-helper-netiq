IF OBJECT_ID ( 'dbo.CC_FetchViewsAndServerGroups', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_FetchViewsAndServerGroups]
GO


CREATE PROCEDURE [dbo].[CC_FetchViewsAndServerGroups]
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_FetchViewsAndServerGroups', @pidx output, @stime output


select vh.ViewID, vh.ObjID, 1 As 'TypeID', o.Name, vh.ParentObjID
	from dbo.ViewServerObject vso, dbo.ViewHierarchy vh, dbo.Object o
	where vso.SrvObjID = vh.ObjID
	and vso.MachObjID IS NULL
	and vh.ObjID = o.ObjID
	and  vso.Status & 0x08000000 = 0
	and   vh.Status & 0x08000000 = 0
	and    o.Status & 0x08000000 = 0
UNION

select v.ViewID, vh.ObjID, 0 As 'TypeID', o.Name, vh.ParentObjID
	from dbo.Views v, dbo.ViewHierarchy vh, dbo.Object o
	where vh.ParentObjID IS NULL
	and vh.ViewID = v.ViewID
	and vh.ObjID  = o.ObjID
	and vh.Status & 0x08000000 = 0
	and  o.Status & 0x08000000 = 0
	and  v.Status & 0x08000000 = 0
IF (@@ERROR <> 0)

BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_FetchViewsAndServerGroups: failed to SELECT views and server groups',18,-1)
	RETURN -1
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


