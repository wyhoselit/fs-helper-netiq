using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class CC_MonitoringPolicy
    {
        public int CCMPID { get; set; }
        public int LocalMGID { get; set; }
        public string KSGName { get; set; }
        public int IsDeleted { get; set; }
        public Nullable<int> NumberOfRetry { get; set; }
        public Nullable<int> KeepExistingJob { get; set; }
        public Nullable<int> KSGChecksum { get; set; }
        public Nullable<int> ReservedInteger1 { get; set; }
        public string ReservedVarchar1 { get; set; }
        public virtual CC_ManagementGroup CC_ManagementGroup { get; set; }
    }
}
