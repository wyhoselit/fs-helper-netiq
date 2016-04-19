using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class KSHistory
    {
        public int LogID { get; set; }
        public int KSID { get; set; }
        public string Name { get; set; }
        public string Operation { get; set; }
        public byte[] UserID { get; set; }
        public int LogTime { get; set; }
        public Nullable<int> VersID { get; set; }
        public string BuildID { get; set; }
        public Nullable<int> SourceID { get; set; }
        public string LogComment { get; set; }
        public int ModificationTime { get; set; }
        public Nullable<int> ReservedInteger1 { get; set; }
        public string ReservedVarchar { get; set; }
    }
}
