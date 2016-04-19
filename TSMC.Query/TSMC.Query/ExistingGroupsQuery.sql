SELECT o.ObjID, o.Name ,o.*, v.*
from Object o, 
ViewHierarchy v 

where o.ObjID=v.ObjID 
and o.TypeID=1 
and o.Status & 0x08000000<>0x08000000 
--and v.ViewID=" & nViewID 
--& " and v.ParentObjID=" & nObjID
