using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class ActionHistory
    {
        public int AHID { get; set; }
        public int ActionID { get; set; }
        public int OwnerJobID { get; set; }
        public int ActionIdx { get; set; }
        public Nullable<int> EventID { get; set; }
        public string KSName { get; set; }
        public int LogTime { get; set; }
        public string Operation { get; set; }
        public int ModificationTime { get; set; }
        public string MachineName { get; set; }
        public Nullable<int> ReservedInteger1 { get; set; }
        public string ReservedVarchar { get; set; }
    }
}
