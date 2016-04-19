SELECT o.ObjID, o.Name, 
o.TypeID, o.Status, 
o.String1, o.String2, o.String3, o.String4, o.String5, 
o.String6, o.String7, o.String8, 
o.RootMachineObjID, 
o.RootSrvObjID, v.ParentObjID 
from Object o, ViewHierarchy v 
where o.ObjID = v.ObjID 
--and v.ViewID=" & viewid & " 
AND o.RootMachineObjID 
in (
	SELECT RootMachineObjID from Object o 
	--where o.ObjID=" & srvObjID & ")" 
	)