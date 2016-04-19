using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class SExRight
    {
        public int RoleID { get; set; }
        public int MachineObjID { get; set; }
        public int RightID { get; set; }
        public virtual QDBObject Object { get; set; }
        public virtual SRole SRole { get; set; }
    }
}
