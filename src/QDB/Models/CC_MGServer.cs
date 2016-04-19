using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class CC_MGServer
    {
        public int LocalMGID { get; set; }
        public int SrvObjID { get; set; }
        public int RootMachineObjID { get; set; }
        public Nullable<int> ModificationTime { get; set; }
        public Nullable<int> ModificationTime_Event { get; set; }
        public Nullable<int> ModificationTime_Job { get; set; }
        public virtual CC_ManagementGroup CC_ManagementGroup { get; set; }
        public virtual QDBObject Object { get; set; }
        public virtual QDBObject Object1 { get; set; }
    }
}
