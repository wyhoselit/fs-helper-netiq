using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class SUserRole
    {
        public string UserName { get; set; }
        public int RoleID { get; set; }
        public virtual SRole SRole { get; set; }
    }
}
