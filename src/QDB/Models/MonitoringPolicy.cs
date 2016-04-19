using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class MonitoringPolicy
    {
        public MonitoringPolicy()
        {
            this.CC_MPCCMPMapping = new List<CC_MPCCMPMapping>();
        }

        public int MonitoringPolicyID { get; set; }
        public int ViewID { get; set; }
        public int ObjID { get; set; }
        public int VirtualKSID { get; set; }
        public int ModificationTime { get; set; }
        public int VHModificationTime { get; set; }
        public int KSModificationTime { get; set; }
        public Nullable<int> NumberOfRetry { get; set; }
        public byte[] CreateUserID { get; set; }
        public virtual ICollection<CC_MPCCMPMapping> CC_MPCCMPMapping { get; set; }
    }
}
