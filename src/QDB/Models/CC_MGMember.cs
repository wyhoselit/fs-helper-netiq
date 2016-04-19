using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class CC_MGMember
    {
        public int MemberID { get; set; }
        public int LocalMGID { get; set; }
        public int VSGID { get; set; }
        public int Type { get; set; }
        public virtual CC_ManagementGroup CC_ManagementGroup { get; set; }
    }
}
