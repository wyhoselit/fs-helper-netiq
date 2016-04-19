using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class JobObject
    {
        public int JobID { get; set; }
        public int TargetObjID { get; set; }
        public int ModificationTime { get; set; }
        public int RootSrvObjID { get; set; }
        public int Status { get; set; }
        public Nullable<byte> QDW_Flag { get; set; }
        public virtual Job Job { get; set; }
        public virtual QDBObject Object { get; set; }
        public virtual QDBObject Object1 { get; set; }
    }
}
