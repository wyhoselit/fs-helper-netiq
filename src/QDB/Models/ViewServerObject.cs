using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class ViewServerObject
    {
        public int ViewID { get; set; }
        public int SrvObjID { get; set; }
        public Nullable<int> MachObjID { get; set; }
        public int IconID { get; set; }
        public Nullable<int> ModificationTime { get; set; }
        public int Status { get; set; }
        public Nullable<byte> QDW_Flag { get; set; }
        public virtual QDBObject Object { get; set; }
        public virtual View View { get; set; }
    }
}
