using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class JobHistory
    {
        public int JHID { get; set; }
        public Nullable<int> JobID { get; set; }
        public string KSName { get; set; }
        public Nullable<int> Status { get; set; }
        public int LogTime { get; set; }
        public string Operation { get; set; }
        public byte[] UserID { get; set; }
        public Nullable<int> VersID { get; set; }
        public string BuildID { get; set; }
        public Nullable<int> SourceID { get; set; }
        public int ModificationTime { get; set; }
        public string MachineName { get; set; }
        public Nullable<int> ReservedInteger1 { get; set; }
        public string ReservedVarchar { get; set; }
    }
}
