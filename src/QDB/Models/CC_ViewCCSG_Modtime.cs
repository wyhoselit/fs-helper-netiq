using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class CC_ViewCCSG_Modtime
    {
        public int VSGID { get; set; }
        public int Type { get; set; }
        public Nullable<int> ModificationTime_Server { get; set; }
        public Nullable<int> ModificationTime_Event { get; set; }
        public Nullable<int> ModificationTime_Job { get; set; }
        public Nullable<int> ReservedInteger1 { get; set; }
    }
}
