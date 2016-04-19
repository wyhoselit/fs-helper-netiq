using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class CC_CMMGLastRetrievalTime_Job
    {
        public int LocalMGID { get; set; }
        public int CacheManagerID { get; set; }
        public int LastRetrievalTime_Job { get; set; }
        public int FullRetrievalRequired_Job { get; set; }
        public int MyLastVSGModRefreshTime_Job { get; set; }
        public Nullable<int> ReservedInteger1 { get; set; }
        public Nullable<int> ReservedInteger2 { get; set; }
        public virtual CC_ManagementGroup CC_ManagementGroup { get; set; }
    }
}
