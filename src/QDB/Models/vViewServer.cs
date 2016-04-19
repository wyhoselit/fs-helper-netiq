using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class vViewServer
    {
        public int ViewID { get; set; }
        public int ServerObjID { get; set; }
        public Nullable<int> MachineObjID { get; set; }
        public Nullable<int> ParentObjID { get; set; }
        public string ObjectName { get; set; }
        public int TypeID { get; set; }
        public string MachineName { get; set; }
        public string ParentObjectName { get; set; }
    }
}
