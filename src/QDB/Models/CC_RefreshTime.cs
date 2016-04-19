using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class CC_RefreshTime
    {
        public int ServerMembershipLastRefreshTime { get; set; }
        public int VSGModTimeLastRefreshTime_Server { get; set; }
        public int VSGModTimeLastRefreshTime_Event { get; set; }
        public int VSGModTimeLastRefreshTime_Job { get; set; }
    }
}
