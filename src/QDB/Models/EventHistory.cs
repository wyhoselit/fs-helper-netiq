using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class EventHistory
    {
        public int EHID { get; set; }
        public int EventID { get; set; }
        public byte[] UserID { get; set; }
        public Nullable<int> LogTime { get; set; }
        public string Operation { get; set; }
        public Nullable<int> Status { get; set; }
        public Nullable<int> ModificationTime { get; set; }
        public string MachineName { get; set; }
        public Nullable<int> ReservedInteger1 { get; set; }
        public string ReservedVarchar { get; set; }
    }
}
