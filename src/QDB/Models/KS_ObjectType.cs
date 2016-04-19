using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class KS_ObjectType
    {
        public int KSID { get; set; }
        public int TypeID { get; set; }
        public Nullable<int> Status { get; set; }
        public virtual K K { get; set; }
        public virtual ObjectType ObjectType { get; set; }
    }
}
