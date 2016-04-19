SELECT o.ObjID, o.Name ,o.*, v.*
from Object o, 
ViewHierarchy v 

where o.ObjID=v.ObjID 
and (o.TypeID=1)
and o.Status & 0x08000000<>0x08000000 
and viewid = 0

DECLARE @Root_id  char(4)

--get all
SET @Root_id= null
PRINT '@Root_id='+COALESCE(''''+@Root_id+'''','null')

;With MachineTree AS
(
	select 
		vh.objid,objName = dbo.GetNameFromObjID(vh.objid), vh.parentObjid,parentobjName = dbo.GetNameFromObjID(vh.parentObjid) 
		,MachineID = dbo.MetaD_fnGetMachineIDFromObjID(vh.objid) , 1 AS LevelOf
			FROM ViewHierarchy vh
				left outer join ViewHierarchy vvh on vh.parentobjid = vh.objid
				where vh.viewid=0 and
				( vh.objid = @Root_id OR (@Root_id is null and vh.parentobjid is null))
				and (dbo.MetaD_fnGetMachineIDFromObjID(vh.objid) = vh.objid or 
				 dbo.MetaD_fnGetMachineIDFromObjID(vh.objid) is NULL )
				
	UNION ALL
		select 
			s.objid,objName = dbo.GetNameFromObjID(s.objid), s.parentObjid,parentobjName = dbo.GetNameFromObjID(s.parentObjid)
			
			, MachineID = dbo.MetaD_fnGetMachineIDFromObjID(s.ObjID),  t.LevelOf+1
			FROM MachineTree t
				Inner Join ViewHierarchy s ON t.ObjID = s.ParentObjID and s.viewid=0
			WHERE
			 (s.ParentObjID = @Root_ID OR @Root_id IS NULL OR t.LevelOf >1)
			and (dbo.MetaD_fnGetMachineIDFromObjID(s.ObjID) = s.ObjID or 
				 dbo.MetaD_fnGetMachineIDFromObjID(s.ObjID) is NULL )
			-- and dbo.GetNameFromObjID(s.objid) <> 'AppManager Proxy Events'
)
select * from MachineTree
