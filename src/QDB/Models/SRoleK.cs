using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class SRoleK
    {
        public Nullable<int> RoleID { get; set; }
        public string KSCategory { get; set; }
        public virtual SRole SRole { get; set; }
    }
}
