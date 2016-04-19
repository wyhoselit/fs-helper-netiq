using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class VirtualJob
    {
        public int VirtualJobID { get; set; }
        public string Name { get; set; }
        public Nullable<int> Status { get; set; }
        public Nullable<int> ObjectGroupID { get; set; }
        public byte[] CreateUserID { get; set; }
        public Nullable<int> CreationTime { get; set; }
        public Nullable<int> VirtualJobXMLPt { get; set; }
        public Nullable<int> VirtualKSID { get; set; }
        public Nullable<int> MonitoringPolicyID { get; set; }
        public Nullable<int> ModificationTime { get; set; }
    }
}
