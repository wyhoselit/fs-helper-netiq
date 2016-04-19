using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class SRoleView
    {
        public int RoleID { get; set; }
        public int ViewID { get; set; }
        public int ViewCategory { get; set; }
        public virtual SRole SRole { get; set; }
        public virtual View View { get; set; }
    }
}
