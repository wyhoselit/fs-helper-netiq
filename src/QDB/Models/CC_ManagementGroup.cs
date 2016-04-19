using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class CC_ManagementGroup
    {
        public CC_ManagementGroup()
        {
            this.CC_CMMGLastRetrievalTime_Event = new List<CC_CMMGLastRetrievalTime_Event>();
            this.CC_CMMGLastRetrievalTime_Job = new List<CC_CMMGLastRetrievalTime_Job>();
            this.CC_CMMGLastRetrievalTime_ObjType = new List<CC_CMMGLastRetrievalTime_ObjType>();
            this.CC_CMMGLastRetrievalTime_Server = new List<CC_CMMGLastRetrievalTime_Server>();
            this.CC_MGMember = new List<CC_MGMember>();
            this.CC_MGServer = new List<CC_MGServer>();
            this.CC_MonitoringPolicy = new List<CC_MonitoringPolicy>();
            this.CC_OCDeletedMGMember = new List<CC_OCDeletedMGMember>();
        }

        public int LocalMGID { get; set; }
        public System.Guid MGGUID { get; set; }
        public string MGName { get; set; }
        public int EventFilterType { get; set; }
        public int JobFilterType { get; set; }
        public int MGServerRepopulationNeeded { get; set; }
        public Nullable<int> ModificationTime { get; set; }
        public virtual ICollection<CC_CMMGLastRetrievalTime_Event> CC_CMMGLastRetrievalTime_Event { get; set; }
        public virtual ICollection<CC_CMMGLastRetrievalTime_Job> CC_CMMGLastRetrievalTime_Job { get; set; }
        public virtual ICollection<CC_CMMGLastRetrievalTime_ObjType> CC_CMMGLastRetrievalTime_ObjType { get; set; }
        public virtual ICollection<CC_CMMGLastRetrievalTime_Server> CC_CMMGLastRetrievalTime_Server { get; set; }
        public virtual ICollection<CC_MGMember> CC_MGMember { get; set; }
        public virtual ICollection<CC_MGServer> CC_MGServer { get; set; }
        public virtual ICollection<CC_MonitoringPolicy> CC_MonitoringPolicy { get; set; }
        public virtual ICollection<CC_OCDeletedMGMember> CC_OCDeletedMGMember { get; set; }
    }
}
