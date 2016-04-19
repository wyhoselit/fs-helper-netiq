Select v.ObjID,v.*
from ViewHierarchy v 
where v.ParentObjID IS NULL 
--and v.ViewID=" & nViewID

