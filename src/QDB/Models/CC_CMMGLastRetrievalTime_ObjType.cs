using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class CC_CMMGLastRetrievalTime_ObjType
    {
        public int LocalMGID { get; set; }
        public int CacheManagerID { get; set; }
        public int LastRetrievalTime_ObjType { get; set; }
        public int FullRetrievalRequired_ObjType { get; set; }
        public int MyLastVSGModRefreshTime_ObjType { get; set; }
        public Nullable<int> ReservedInteger1 { get; set; }
        public Nullable<int> ReservedInteger2 { get; set; }
        public virtual CC_ManagementGroup CC_ManagementGroup { get; set; }
    }
}
