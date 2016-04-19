using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class SUser
    {
        public string UserName { get; set; }
        public string LoginName { get; set; }
        public int RoleID { get; set; }
        public int Status { get; set; }
        public int SQLMode { get; set; }
        public virtual SRole SRole { get; set; }
    }
}
