using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class CC_CMMGLastRetrievalTime_Event
    {
        public int LocalMGID { get; set; }
        public int CacheManagerID { get; set; }
        public int LastRetrievalTime_Event { get; set; }
        public int FullRetrievalRequired_Event { get; set; }
        public int MyLastVSGModRefreshTime_Event { get; set; }
        public Nullable<int> ReservedInteger1 { get; set; }
        public Nullable<int> ReservedInteger2 { get; set; }
        public virtual CC_ManagementGroup CC_ManagementGroup { get; set; }
    }
}
