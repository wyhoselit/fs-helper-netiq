using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class CC_SrvEventJobCount
    {
        public int RootMachineObjID { get; set; }
        public int SrvObjID { get; set; }
        public Nullable<int> C1EventCount { get; set; }
        public Nullable<int> C2EventCount { get; set; }
        public Nullable<int> C3EventCount { get; set; }
        public Nullable<int> C4EventCount { get; set; }
        public Nullable<int> JobCount { get; set; }
        public virtual QDBObject Object { get; set; }
    }
}
