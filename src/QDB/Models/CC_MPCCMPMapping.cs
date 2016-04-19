using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class CC_MPCCMPMapping
    {
        public int CCMPID { get; set; }
        public int MemberID { get; set; }
        public int MonitoringPolicyID { get; set; }
        public Nullable<int> ReservedInteger1 { get; set; }
        public byte[] ReservedVarchar1 { get; set; }
        public virtual MonitoringPolicy MonitoringPolicy { get; set; }
    }
}
