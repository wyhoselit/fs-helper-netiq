using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class QDW_Object
    {
        public int NQObjID { get; set; }
        public string Name { get; set; }
        public int TypeID { get; set; }
        public string TypeName { get; set; }
        public string ParentTypeName { get; set; }
        public int DiscoveryTime { get; set; }
        public int Status { get; set; }
        public string String1 { get; set; }
        public string String2 { get; set; }
        public string String3 { get; set; }
        public string String4 { get; set; }
        public string String5 { get; set; }
        public string String6 { get; set; }
        public string String7 { get; set; }
        public string String8 { get; set; }
        public Nullable<int> RootMachineObjID { get; set; }
        public string RootMachineName { get; set; }
        public int ModificationTime { get; set; }
        public Nullable<int> RootSrvObjID { get; set; }
        public string RootSrvName { get; set; }
        public string ApplicationLevel { get; set; }
        public string LeafLevel { get; set; }
    }
}
