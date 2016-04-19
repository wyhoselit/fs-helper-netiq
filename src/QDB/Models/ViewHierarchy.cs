using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class ViewHierarchy
    {
        public int ViewID { get; set; }
        public int ObjID { get; set; }
        public Nullable<int> ParentObjID { get; set; }
        public int IconID { get; set; }
        public Nullable<int> ModificationTime { get; set; }
        public int Status { get; set; }
        public Nullable<byte> QDW_Flag { get; set; }
        public virtual QDBObject Object { get; set; }
        public virtual View View { get; set; }
    }
}
