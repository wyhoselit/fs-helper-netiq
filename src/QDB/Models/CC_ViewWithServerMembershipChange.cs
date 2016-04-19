using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class CC_ViewWithServerMembershipChange
    {
        public int ViewID { get; set; }
        public virtual View View { get; set; }
    }
}
