using System;

namespace NetIQWebAPP.Models
{
    public class ViewServerObject
    {
        public int IconID { get; set; }

        public Nullable<int> MachObjID { get; set; }

        public Nullable<int> ModificationTime { get; set; }

        public virtual QDBObject Object { get; set; }

        public Nullable<byte> QDW_Flag { get; set; }

        public int SrvObjID { get; set; }

        public int Status { get; set; }

        public virtual View View { get; set; }

        public int ViewID { get; set; }
    }
}