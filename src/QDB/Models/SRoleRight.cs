using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class SRoleRight
    {
        public int RoleID { get; set; }
        public int RightID { get; set; }
        public int ViewID { get; set; }
        public int Value { get; set; }
        public Nullable<int> GroupID { get; set; }
        public virtual SRole SRole { get; set; }
    }
}
