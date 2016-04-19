using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class KPW
    {
        public int KPWID { get; set; }
        public Nullable<int> MachineObjID { get; set; }
        public byte[] CreateUserID { get; set; }
        public int CreateTime { get; set; }
        public string Label { get; set; }
        public string SubLabel { get; set; }
        public byte[] Val1 { get; set; }
        public byte[] Val2 { get; set; }
        public byte[] Val3 { get; set; }
        public virtual QDBObject Object { get; set; }
    }
}
