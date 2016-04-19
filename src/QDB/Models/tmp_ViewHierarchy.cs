using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class tmp_ViewHierarchy
    {
        public int ViewID { get; set; }
        public int ObjID { get; set; }
        public Nullable<int> ParentObjID { get; set; }
        public Nullable<int> IconID { get; set; }
        public int ModificationTime { get; set; }
        public Nullable<int> Status { get; set; }
        public Nullable<int> RootMachineObjID { get; set; }
        public Nullable<int> RootSrvObjID { get; set; }
        public Nullable<int> TypeID { get; set; }
    }
}
