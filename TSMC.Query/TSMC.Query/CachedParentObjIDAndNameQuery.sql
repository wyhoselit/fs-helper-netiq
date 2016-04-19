select v.ParentObjID, o.Name 
from ViewHierarchy v, 
Object o where v.ObjID=o.ObjID 
--and v.ViewID=" & nViewID & " 
--and v.ObjID=" & nObjID
