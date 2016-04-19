
-- select the top level object in the view
select o.ObjID, o.Name, o.TypeID, v.IconID, o.RootMachineObjID 
from Object o, ViewHierarchy v 
where o.ObjID=v.ObjID 
and v.ParentObjID IS NULL 
--and v.ViewID=" & nViewID
		

--select only items that have a group as a parent		
select o.ObjID, o.Name, o.TypeID,
 v.IconID, o.RootMachineObjID
  from Object o, Object p, ViewHierarchy v
   where o.ObjID=v.ObjID 
   and v.ParentObjID=p.ObjID 
   and p.TypeID=1 
   and o.Status & 0x08000000<>0x08000000 
   --and v.ViewID=" & nViewID & " 
   --and v.ParentObjID=" & nObjID & "
    ORDER BY o.Name
