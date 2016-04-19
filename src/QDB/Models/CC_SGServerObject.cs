using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class CC_SGServerObject
    {
        public int SGObjID { get; set; }
        public int SrvObjID { get; set; }
        public int MachObjID { get; set; }
        public Nullable<int> ModificationTime { get; set; }
        public int Status { get; set; }
        public virtual QDBObject Object { get; set; }
        public virtual QDBObject Object1 { get; set; }
        public virtual QDBObject Object2 { get; set; }
    }
}
