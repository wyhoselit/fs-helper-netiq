using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class CC_FetchTrace
    {
        public System.DateTime InsertTime { get; set; }
        public int ModificationTime { get; set; }
        public Nullable<int> EventID { get; set; }
        public Nullable<int> JobID { get; set; }
        public Nullable<int> ObjID { get; set; }
        public string Name { get; set; }
        public int Status { get; set; }
    }
}
