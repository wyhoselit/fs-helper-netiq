SELECT O.ObjID, 
O.RootSrvObjID, 
O.Name, O.TypeID, 
O.RootMachineObjID, O.Status, 
O.C1EventCount, O.C2EventCount, 
O.C3EventCount, O.C4EventCount, O.JobCount, 
O.ModificationTime, O.RootMachineObjID, 
O.String1 
FROM Object O, ViewHierarchy v 

where O.ObjID=v.ObjID
 and O.Status & 0x08000000<>0x08000000 
--and v.ViewID="&viewID&" and v.ParentObjID="&rootID
